From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking Issue For Code Signing Differences on macos
Date: Mon, 07 Apr 2025 13:33:05 +0000
Message-ID: <396823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396823
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Summary
There are a few packages that are unreproducible due to inconsistencies in the ad-hoc code signing process. Specifically, the CDHash values differ between otherwise identical builds, causing reproducibility tests to fail.

### Technical Details
Running a `codesign` diff reveals differences in the generated signatures
```diff
diff -Naur <(codesign -dv --verbose=4 /nix/store/pkm23llnl4s93riqdqv0gky8d6kzbl3m-nyan-0.3.1/lib/libnyan.0.3.0.dylib 2>&1) <(codesign -dv --verbose=4 /nix/store/pkm23llnl4s93riqdqv0gky8d6kzbl3m-nyan-0.3.1.check/lib/libnyan.0.3.0.dylib 2>&1)
--- /dev/fd/11	2025-04-04 14:17:49
+++ /dev/fd/12	2025-04-04 14:17:49
@@ -1,4 +1,4 @@
-Executable=/nix/store/pkm23llnl4s93riqdqv0gky8d6kzbl3m-nyan-0.3.1/lib/libnyan.0.3.0.dylib
+Executable=/nix/store/pkm23llnl4s93riqdqv0gky8d6kzbl3m-nyan-0.3.1.check/lib/libnyan.0.3.0.dylib
 Identifier=libnyan.0.3.0.dylib
 Format=Mach-O thin (arm64)
 CodeDirectory v=20400 size=7256 flags=0x20002(adhoc,linker-signed) hashes=223+0 location=embedded
@@ -6,16 +6,16 @@
 VersionMin=721664
 VersionSDK=721664
 Hash type=sha256 size=32
-CandidateCDHash sha256=69e99e585a7ff0dfeb9ffc86131ba7d8261c0a3d
-CandidateCDHashFull sha256=69e99e585a7ff0dfeb9ffc86131ba7d8261c0a3db58672ddeb9ebc539fc88b4c
+CandidateCDHash sha256=d2b953c97389a797025fa9c38875964471f6fb0e
+CandidateCDHashFull sha256=d2b953c97389a797025fa9c38875964471f6fb0ef4268f708c94c9bfc46d0e93
 Hash choices=sha256
-CMSDigest=69e99e585a7ff0dfeb9ffc86131ba7d8261c0a3db58672ddeb9ebc539fc88b4c
+CMSDigest=d2b953c97389a797025fa9c38875964471f6fb0ef4268f708c94c9bfc46d0e93
 CMSDigestType=2
 Executable Segment base=0
 Executable Segment limit=507904
 Executable Segment flags=0x0
 Page size=4096
-CDHash=69e99e585a7ff0dfeb9ffc86131ba7d8261c0a3d
+CDHash=d2b953c97389a797025fa9c38875964471f6fb0e
 Signature=adhoc
 Info.plist=not bound
 TeamIdentifier=not set
```
- These differences are not visible in standard `otool -l` output but appear in binary diffoscope comparisons
- Disabling ad-hoc code signing with `-Wl,-no_adhoc_codesign` resolves the reproducibility differences but renders binaries non-executable on Apple Silicon
- The fact that CDHash values differ suggests the binary content itself has subtle differences before reaching the signing step
___
As @Liamolucko pointed out [here](https://github.com/NixOS/nixpkgs/pull/397632#issue-2985095304) and [#394620](https://github.com/NixOS/nixpkgs/pull/394620), the derivation was actually reproducible all along — the apparent differences were due to how --rebuild behaves on macOS. Because the Nix sandbox on macOS can’t remap paths the same way as on Linux, rebuilt outputs end up with a different store path. Nix tries to fix this by replacing the temporary path with the expected one afterward, but in this case, the macOS codesigning system bakes the original path into the binary’s signature. That means even after substitution, the binaries still differ due to mismatched hashes in the signature.

### Liam's Low-Tech Solution:
```sh
drv=$(nix eval .#judy --apply "pkg: (pkg.overrideAttrs { __REBUILD = true; }).drvPath" --raw)
out=$(nix derivation show "$drv" | jq -r ".[].outputs.out.path")

nix build "$drv^*" --no-link
cp -r "$out" rebuild-1

nix store delete "$out" --option keep-outputs false
nix build "$drv^*" --no-link
cp -r "$out" rebuild-2

diff -r rebuild-1 rebuild-2
```
- [x] #394620
- [x] #389710
- [x] #389716
- [ ] #310964

cc: @raboof

---
GitHub: https://github.com/NixOS/nixpkgs/issues/396823
