From: "cilki" <cilki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cyclonedx-cli
Date: Thu, 28 Nov 2024 15:46:18 +0000
Message-ID: <359875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359875
X-GitHub-Login: cilki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *cyclonedx-cli* from unstable

## Build log

Build Log
```
        … while calling the 'derivationStrict' builtin              
          at <nix/derivation-internal.nix>:34:12:          
            33|                                                                    
            34|   strict = derivationStrict drvAttrs;              
              |            ^                                               
            35|                                                            
                                                                               
        … while evaluating derivation 'cyclonedx-cli-0.25.1'         
          whose name attribute is located at /nix/store/k5g5frkf231kzsrnc8szlg229ychpcqy-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7                                                                                                                                        
                                                                                                                                            
        … while evaluating attribute 'nativeBuildInputs' of derivation 'cyclonedx-cli-0.25.1'         
          at /nix/store/k5g5frkf231kzsrnc8szlg229ychpcqy-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:380:7:   
           379|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;                
           380|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;                     
              |       ^                                                           
           381|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;          
                            
        (stack trace truncated; use '--show-trace' to show the full, detailed trace)

        error: Package ‘dotnet-runtime-6.0.36’ in /nix/store/k5g5frkf231kzsrnc8szlg229ychpcqy-nixpkgs/nixpkgs/pkgs/development/compilers/dotnet/build-dotnet.nix:212 is marked as insecure, refusing to evaluate. 

        Known issues:
         - Dotnet SDK 6.0.36 is EOL, please use 8.0 (LTS) or 9.0 (Current)
```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.1, Debian GNU/Linux, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359875
