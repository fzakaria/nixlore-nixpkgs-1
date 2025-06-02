From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackaes.FileShareDir: Fails to cross-compile RiscV
Date: Mon, 02 Jun 2025 18:16:25 +0000
Message-ID: <413315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413315
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Running

```
nix build -L .#pkgsCross.riscv64.perlPackages.file-sharedir
```

fails to cross compile with error

```
perl5.40.0-File-ShareDir> Running phase: unpackPhase                                                                                                          
perl5.40.0-File-ShareDir> unpacking source archive /nix/store/dbrympqgvc8lyjs3572apxxngdh6jy4j-File-ShareDir-1.118.tar.gz
perl5.40.0-File-ShareDir> source root is File-ShareDir-1.118                                                                                                  
perl5.40.0-File-ShareDir> setting SOURCE_DATE_EPOCH to timestamp 1603260759 of file "File-ShareDir-1.118/META.yml"
perl5.40.0-File-ShareDir> Running phase: patchPhase                                                                                                           
perl5.40.0-File-ShareDir> Running phase: updateAutotoolsGnuConfigScriptsPhase                                                                                 
perl5.40.0-File-ShareDir> Running phase: updateAutotoolsGnuConfigScriptsPhase
perl5.40.0-File-ShareDir> Running phase: configurePhase                                                                                                       
perl5.40.0-File-ShareDir> patching ./t/05_class.t...                                                                                                          
perl5.40.0-File-ShareDir> patching ./t/00_prereqs.t...
perl5.40.0-File-ShareDir> patching ./t/06_old.t...                                                                                                            
perl5.40.0-File-ShareDir> patching ./t/01_compile.t...                                                                                                        
perl5.40.0-File-ShareDir> patching ./t/02_main.t...                                                                                                           
perl5.40.0-File-ShareDir> patching ./t/04_fail.t...                                                                                                           
perl5.40.0-File-ShareDir> patching ./Makefile.PL...                                                                                                           
perl5.40.0-File-ShareDir> Can't load module IO, dynamic loading not available in this perl.                                                                   
perl5.40.0-File-ShareDir>   (You may need to build a new perl executable which either supports                                                                
perl5.40.0-File-ShareDir>   dynamic loading or has the IO module statically linked into it.)
perl5.40.0-File-ShareDir>  at /nix/store/8995snkpw471chfjry6pkh6pii2pcssa-perl-riscv64-unknown-linux-gnu-5.40.0/lib/perl5/5.40.0/riscv64-linux/IO/Handle.pm li
ne 276.                                                                                                                                                       
perl5.40.0-File-ShareDir> Compilation failed in require at /nix/store/8995snkpw471chfjry6pkh6pii2pcssa-perl-riscv64-unknown-linux-gnu-5.40.0/lib/perl5/5.40.0/
riscv64-linux/IO/Handle.pm line 276.                                                                                                                          
perl5.40.0-File-ShareDir> BEGIN failed--compilation aborted at /nix/store/8995snkpw471chfjry6pkh6pii2pcssa-perl-riscv64-unknown-linux-gnu-5.40.0/lib/perl5/5.4
0.0/riscv64-linux/IO/Handle.pm line 276.                                                                                                                      
perl5.40.0-File-ShareDir> Compilation failed in require at /nix/store/8995snkpw471chfjry6pkh6pii2pcssa-perl-riscv64-unknown-linux-gnu-5.40.0/lib/perl5/5.40.0/
riscv64-linux/IO/Seekable.pm line 100.  
perl5.40.0-File-ShareDir> BEGIN failed--compilation aborted at /nix/store/8995snkpw471chfjry6pkh6pii2pcssa-perl-riscv64-unknown-linux-gnu-5.40.0/lib/perl5/5.40.0/riscv64-linux/IO/Seekable.pm line 100.                                                                                                                    
perl5.40.0-File-ShareDir> Compilation failed in require at /nix/store/8995snkpw471chfjry6pkh6pii2pcssa-perl-riscv64-unknown-linux-gnu-5.40.0/lib/perl5/5.40.0/riscv64-linux/IO/File.pm line 124.                                                                                                                            
perl5.40.0-File-ShareDir> BEGIN failed--compilation aborted at /nix/store/8995snkpw471chfjry6pkh6pii2pcssa-perl-riscv64-unknown-linux-gnu-5.40.0/lib/perl5/5.40.0/riscv64-linux/IO/File.pm line 124.                                                                                                                        
perl5.40.0-File-ShareDir> Compilation failed in require at inc/latest/private.pm line 10.
perl5.40.0-File-ShareDir> BEGIN failed--compilation aborted at inc/latest/private.pm line 10.
perl5.40.0-File-ShareDir> Compilation failed in require at inc/latest.pm line 5.
perl5.40.0-File-ShareDir> Compilation failed in require at Makefile.PL line 18. 
perl5.40.0-File-ShareDir> BEGIN failed--compilation aborted at Makefile.PL line 18.

```

### Steps to reproduce

```
nix build -L .#pkgsCross.riscv64.perlPackages.file-sharedir
```

### Expected behaviour

Build succeeds

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.31, NixOS, 25.11 (Xantusia), 25.11.20250601.0d0bc64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/nfhd4av80pvzyikkpym3x1x2gk304fym-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413315
