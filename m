From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: nyan
Date: Fri, 04 Apr 2025 14:46:39 +0000
Message-ID: <389710.c2778948156@nixpkgs.nixlore.dev>
In-Reply-To: <389710@nixpkgs.nixlore.dev>
References: <389710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389710#issuecomment-2778948156
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @raboof unfortunately, the `-no_adhoc_codesign` flag caused the program not to run on apple silicon, but now I can confirm that the differences come from their code signatures. here's the output of the diff when I checked using `codesign`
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
is there a way I can sign the executables way in a more deterministic way? maybe in a postBuild phase?
