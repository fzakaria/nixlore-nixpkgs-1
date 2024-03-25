From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bash: hash mismatch?
Date: Mon, 25 Mar 2024 07:34:17 +0000
Message-ID: <298864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298864
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I tried to `nix build .#xapian --offline --rebuild` because of #298828 and got a hash mismatch for the bash derivation:

```
error: hash mismatch in fixed-output derivation '/nix/store/5jrd75v747s76s16zxk59384xfcjqn58-bash-5.2.tar.gz.drv':                                                                                                  
         specified: sha256-oTnBZt9/9EccXgczBRZC7lVWwcyKSnjxRVg8XIGrMvs=                                                                                                                                             
            got:    sha256-0ofL38Lr0XXVdJAbqpJb2oCQelqqUmG2z6JLdIRjUkE=                                                                                                                                             
error: 1 dependencies of derivation '/nix/store/1fvk81nk6b0zvcrn14whs2c3zn9pbq0q-bash-5.2p26.drv' failed to build                                                                                                   
error: 1 dependencies of derivation '/nix/store/nhjzpkf3mp8cana2769sapgkyviyrb1w-bash-5.2p26.drv' failed to build                                                                                                   
error: 1 dependencies of derivation '/nix/store/rx8nvf07w150qpnj2b33fvrvli61xk6j-bash-5.2p26.drv' failed to build                                                                                                   
error: 1 dependencies of derivation '/nix/store/vkz515grgl3dakz3n8qc7zz2ww3yaljk-bash-5.2p26.drv' failed to build                                                                                                   
error (ignored): error: cannot unlink '/tmp/nix-build-perl-5.38.2.drv-0/perl-5.38.2': Directory not empty                                                                                                           
error: 1 dependencies of derivation '/nix/store/6g8pm5l0g8y05sqia9d0j1xdvdif2avk-autoconf-2.72.tar.xz.drv' failed to build                                                                                          
error: 1 dependencies of derivation '/nix/store/p5y13bnrsb3vjl66m7dq8mvdlwikfmgm-automake-1.16.5.tar.xz.drv' failed to build                                                                                        
error: 1 dependencies of derivation '/nix/store/pb22q0s864syfqrzv22clvkvv933mfma-gnum4-1.4.19.drv' failed to build                                                                                                  
error: 1 dependencies of derivation '/nix/store/q6s4pv3ck6qrhzilcwll41jpvsl14dbk-install-shell-files.drv' failed to build                                                                                           
error: 1 dependencies of derivation '/nix/store/rkxzihjaskwm8b598575awyq388v9b8h-libtool-2.4.7.drv' failed to build                                                                                                 
error: 1 dependencies of derivation '/nix/store/ix0fw97g0qrlsdalpvwxvybbnmnciwpf-linux-pam-1.6.0.drv' failed to build                                                                                               
error: 1 dependencies of derivation '/nix/store/jvx31y3f5pal2clcvh0lwym3d7iy8nr5-autoreconf-hook.drv' failed to build                                                                                               
error: 1 dependencies of derivation '/nix/store/p86l093gmrzhci3h4ac13j1b04xb2zl1-xapian-1.4.25.drv' failed to build 
```

### Steps To Reproduce

Steps to reproduce the behavior:
1. `git fetch https://github.com/nixos/nixpkgs master`
2. `git checkout ea37b82acd5737fa9f250f1452afafc3903ba4f7`
3. `nix build .#xapian --offline --rebuild`

### Notify maintainers

@dtzWill 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`                                                                                                                                                                                         
 - host os: `Linux 6.1.77, NixOS, 23.11 (Tapir), 23.11.git.878ef7d9721b`                                                                                                                                            
 - multi-user?: `yes`                                                                                                                                                                                               
 - sandbox: `yes`                                                                                                                                                                                                   
 - version: `nix-env (Nix) 2.18.1`                                                                                                                                                                                  
 - nixpkgs: `/var/src/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298864
