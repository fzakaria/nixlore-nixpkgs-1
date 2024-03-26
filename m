From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell /tmp/ directories deleted while still in use
Date: Tue, 26 Mar 2024 18:38:02 +0000
Message-ID: <299272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299272
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I occasionally encounter errors such as
```
[skainswo@bitbop-proxy-arm:~/dev/bitbop/cherami]$ cargo build                                                                                               
   Compiling libc v0.2.152                                                                                                                                  
   Compiling autocfg v1.1.0                                                                                                                                 
error: couldn't create a temp dir: No such file or directory (os error 2) at path "/tmp/nix-shell.s7uxvf/rustcoG5wgG"                                       
                                                                                                                                                            
error: could not compile `libc` (build script) due to previous error                                                                                        
warning: build failed, waiting for other jobs to finish...                                                                                                  
error: couldn't create a temp dir: No such file or directory (os error 2) at path "/tmp/nix-shell.s7uxvf/rustcuBk6VG"                                       
                                                                                                                                                            
error: could not compile `autocfg` (lib) due to previous error                                                                                              
```
in nix-shell sessions that have been open for a while.


### Steps to reproduce
Open a nix-shell and leave it running for a few days. Then attempt to build some rust code.

## Technical details

```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.75, NixOS, 23.11 (Tapir), 23.11.5541.56528ee42526`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299272
