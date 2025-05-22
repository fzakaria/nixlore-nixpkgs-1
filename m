From: "pattakosn" <pattakosn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: joplin
Date: Thu, 22 May 2025 21:57:20 +0000
Message-ID: <409915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409915
X-GitHub-Login: pattakosn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

since a couple of days i couldn't update my system because of this issue until i removed joplin from the list of systemPackages. i have now upgraded my system and i now tried 
```
nix-shell -p joplin
```
and i got again the same error that i attach 

When i tried to extract /nix/store/jb1wi55v5z2gzx2rjma0v5323fij6wjp-pngjs-6.0.0.tgz i also got the same error as the lib dir that is created is missing the execute permission

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/298167593

### Relevant log output

```console
error: builder for '/nix/store/1hgwz3895c5nx7hhq8h2npl0cl51xfqm-joplin-3.2.3.drv' failed with exit code 1;
       last 25 log lines:
       > unpacking source archive /nix/store/jb1wi55v5z2gzx2rjma0v5323fij6wjp-pngjs-6.0.0.tgz
       > tar: package/lib/bitmapper.js: Cannot open: Permission denied
       > tar: package/lib/bitpacker.js: Cannot open: Permission denied
       > tar: package/lib/chunkstream.js: Cannot open: Permission denied
       > tar: package/lib/constants.js: Cannot open: Permission denied
       > tar: package/lib/crc.js: Cannot open: Permission denied
       > tar: package/lib/filter-pack.js: Cannot open: Permission denied
       > tar: package/lib/filter-parse-async.js: Cannot open: Permission denied
       > tar: package/lib/filter-parse-sync.js: Cannot open: Permission denied
       > tar: package/lib/filter-parse.js: Cannot open: Permission denied
       > tar: package/lib/format-normaliser.js: Cannot open: Permission denied
       > tar: package/lib/interlace.js: Cannot open: Permission denied
       > tar: package/lib/packer-async.js: Cannot open: Permission denied
       > tar: package/lib/packer-sync.js: Cannot open: Permission denied
       > tar: package/lib/packer.js: Cannot open: Permission denied
       > tar: package/lib/paeth-predictor.js: Cannot open: Permission denied
       > tar: package/lib/parser-async.js: Cannot open: Permission denied
       > tar: package/lib/parser-sync.js: Cannot open: Permission denied
       > tar: package/lib/parser.js: Cannot open: Permission denied
       > tar: package/lib/png-sync.js: Cannot open: Permission denied
       > tar: package/lib/png.js: Cannot open: Permission denied
       > tar: package/lib/sync-inflate.js: Cannot open: Permission denied
       > tar: package/lib/sync-reader.js: Cannot open: Permission denied
       > tar: Exiting with failure status due to previous errors
       > do not know how to unpack source archive /nix/store/jb1wi55v5z2gzx2rjma0v5323fij6wjp-pngjs-6.0.0.tgz
       For full logs, run:
         nix log /nix/store/1hgwz3895c5nx7hhq8h2npl0cl51xfqm-joplin-3.2.3.drv
```

### Additional context

i just saw on hydra that this package was also failing for the last 6 days until now. i do not know if it is possible that i am using a mirror that is not yet syncronised

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7, NixOS, 25.11 (Xantusia), 25.11pre803506.2795c506fe8f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/nvw9cf1nffldxzahsbiv7jgfp832i26b-nixos/nixos`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409915
