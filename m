From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `github-runner` is not reproducible
Date: Sun, 24 Nov 2024 21:16:09 +0000
Message-ID: <358808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358808
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A github-runner && nix-build '<nixpkgs>' -A github-runner --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#github-runner && nix build nixpkgs#github-runner --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A github-runner)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#github-runner)
```
## Additional context

Following the above to build from `<nixpkgs>`, I get:

sample diff
```
$> diffoscope --exclude-directory-metadata recursive /nix/store/c8zz472nigi42cdj1a2d8cjj6b7sg8wg-github-runner-2.316.1 /nix/store/c8zz472nigi42cdj1a2d8cjj6b7sg8wg-github-runner-2.316.1.check
--- /nix/store/c8zz472nigi42cdj1a2d8cjj6b7sg8wg-github-runner-2.316.1
+++ /nix/store/c8zz472nigi42cdj1a2d8cjj6b7sg8wg-github-runner-2.316.1.check
│   --- /nix/store/c8zz472nigi42cdj1a2d8cjj6b7sg8wg-github-runner-2.316.1/lib
├── +++ /nix/store/c8zz472nigi42cdj1a2d8cjj6b7sg8wg-github-runner-2.316.1.check/lib
│ │   --- /nix/store/c8zz472nigi42cdj1a2d8cjj6b7sg8wg-github-runner-2.316.1/lib/github-runner
│ ├── +++ /nix/store/c8zz472nigi42cdj1a2d8cjj6b7sg8wg-github-runner-2.316.1.check/lib/github-runner
│ │ │   --- /nix/store/c8zz472nigi42cdj1a2d8cjj6b7sg8wg-github-runner-2.316.1/lib/github-runner/Runner.Sdk.dll
│ │ ├── +++ /nix/store/c8zz472nigi42cdj1a2d8cjj6b7sg8wg-github-runner-2.316.1.check/lib/github-runner/Runner.Sdk.dll
│ │ │ ├── pedump {}
│ │ │ │ @@ -1,12 +1,12 @@
│ │ │ │  
│ │ │ │  COFF Header:
│ │ │ │  	                Machine: 0x8664
│ │ │ │  	               Sections: 0x0002
│ │ │ │ -	             Time stamp: 0x8c7cec68
│ │ │ │ +	             Time stamp: 0x81289730
│ │ │ │  	Pointer to Symbol Table: 0x00000000
│ │ │ │  	   	   Symbol Count: 0x00000000
│ │ │ │  	   Optional Header Size: 0x00f0
│ │ │ │  	   	Characteristics: 0x2022
│ │ │ │  
│ │ │ │  PE Header:
│ │ │ │  	         Magic (0x010b): 0x020b
│ │ │   --- /nix/store/c8zz472nigi42cdj1a2d8cjj6b7sg8wg-github-runner-2.316.1/lib/github-runner/Runner.Sdk.pdb
│ │ ├── +++ /nix/store/c8zz472nigi42cdj1a2d8cjj6b7sg8wg-github-runner-2.316.1.check/lib/github-runner/Runner.Sdk.pdb
│ │ │ @@ -1,16 +1,16 @@
│ │ │  00000000: 4253 4a42 0100 0100 0000 0000 0c00 0000  BSJB............
│ │ │  00000010: 5044 4220 7631 2e30 0000 0000 0000 0600  PDB v1.0........
│ │ │  00000020: 7c00 0000 8400 0000 2350 6462 0000 0000  |.......#Pdb....
│ │ │  00000030: 0001 0000 4013 0000 237e 0000 4014 0000  ....@...#~..@...
│ │ │  00000040: f002 0000 2353 7472 696e 6773 0000 0000  ....#Strings....
│ │ │  00000050: 3017 0000 0400 0000 2355 5300 3417 0000  0.......#US.4...
│ │ │  00000060: 7000 0000 2347 5549 4400 0000 a417 0000  p...#GUID.......
│ │ │ -00000070: 3c43 0000 2342 6c6f 6200 0000 a915 d296  <C..#Blob.......
│ │ │ -00000080: 5f22 a146 beb1 d4de 5b35 74d7 a27a 1aef  _".F....[5t..z..
│ │ │ +00000070: 3c43 0000 2342 6c6f 6200 0000 d296 1ab2  <C..#Blob.......
│ │ │ +00000080: 3669 8e40 ac35 7a4f 2afb b6f3 802c 58d6  6i.@.5zO*....,X.
│ │ │  00000090: 0000 0000 571f b61f 090e 0000 0100 0000  ....W...........
│ │ │  000000a0: af00 0000 2d00 0000 8e00 0000 be00 0000  ....-...........
│ │ │  000000b0: de00 0000 1100 0000 9801 0000 1200 0000  ................
│ │ │  000000c0: 7a00 0000 3600 0000 0100 0000 0200 0000  z...6...........
│ │ │  000000d0: 0800 0000 1800 0000 2600 0000 1900 0000  ........&.......
│ │ │  000000e0: 0100 0000 3400 0000 0100 0000 0100 0000  ....4...........
│ │ │  000000f0: 1500 0000 1800 0000 0300 0000 2800 0000  ............(...
│ │ │ @@ -378,17 +378,17 @@
│ │ │  00001790: 1710 72f8 1ea6 a96d c7f8 7448 be62 68bc  ..r....m..tH.bh.
│ │ │  000017a0: 5630 df71 0005 6275 696c 6403 7372 630a  V0.q..build.src.
│ │ │  000017b0: 5275 6e6e 6572 2e53 646b 0f41 6374 696f  Runner.Sdk.Actio
│ │ │  000017c0: 6e50 6c75 6769 6e2e 6373 072f 0001 0707  nPlugin.cs./....
│ │ │  000017d0: 0b16 2098 1a25 b4e4 32a2 4342 5ae4 85f0  .. ..%..2.CBZ...
│ │ │  000017e0: 672d 8632 ae15 9f15 f4cc f743 8763 aa4b  g-.2.......C.c.K
│ │ │  000017f0: c694 5211 4275 696c 6443 6f6e 7374 616e  ..R.BuildConstan
│ │ │ -00001800: 7473 2e63 7307 2f00 0107 070b 4f20 4874  ts.cs./.....O Ht
│ │ │ -00001810: 472e cf6a a869 09f5 99be 31f1 aee3 e24f  G..j.i....1....O
│ │ │ -00001820: 4688 682b 8d9f 5d0a ac0b 2858 c538 0f49  F.h+..]...(X.8.I
│ │ │ +00001800: 7473 2e63 7307 2f00 0107 070b 4f20 c9f2  ts.cs./.....O ..
│ │ │ +00001810: 46f1 d061 dbbe bc69 ab71 22f4 7891 48a7  F..a...i.q".x.H.
│ │ │ +00001820: 9e13 b81a addd f689 140c 7de6 ede9 0f49  ..........}....I
│ │ │  00001830: 5472 6163 6557 7269 7465 722e 6373 082f  TraceWriter.cs./
│ │ │  00001840: 0001 0707 0b80 8a20 f7a7 fd61 98d2 1413  ....... ...a....
│ │ │  00001850: 25f9 7a0c 2b54 01bf 1a0c d710 61e8 f3f4  %.z.+T......a...
│ │ │  00001860: b306 21de b0a4 3d50 1150 726f 6365 7373  ..!...=P.Process
│ │ │  00001870: 496e 766f 6b65 722e 6373 082f 0001 0707  Invoker.cs./....
│ │ │  00001880: 0b80 c420 6a5a 410a 03ba fef0 9ba7 ac9a  ... jZA.........
│ │ │  00001890: f951 4d7f 74bc 6501 410f a2a6 0b05 9e1f  .QM.t.e.A.......
```
...which I'm guessing is just timestamps. But building from the Nixpkgs repo at 06e8efb692de7a931f75289e01b6ee410aaf2e74 + backport #358699, I get:
```
$> diffoscope --exclude-directory-metadata recursive \
	/nix/store/lrv6b4icpdy2cz5g1pqsnphi12i85k8q-github-runner-2.321.0 /nix/store/lrv6b4icpdy2cz5g1pqsnphi12i85k8q-github-runner-2.321.0.check \
	| wc -l
47085
```
## Notify maintainers

@veehaitch @kfollesdal @aanderse @zimbatm

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358808
