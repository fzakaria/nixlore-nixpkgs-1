From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/caddy: Fix default log file for http:// hostnames
Date: Tue, 07 Jan 2025 13:25:32 +0000
Message-ID: <371802.c2575292754@nixpkgs.nixlore.dev>
In-Reply-To: <371802@nixpkgs.nixlore.dev>
References: <371802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371802#issuecomment-2575292754
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes `nixosTests.dokuwiki`, but I could not run `nixosTests.caddy` due to an unrelated error:

```
error: hash mismatch in fixed-output derivation '/nix/store/421acz3c6hwrvw28fllk92674f0cj8wh-caddy-src-with-plugins-9b8196a94dcec133c627ba33c9910da7-2.9.0.drv':                                                                                               
         specified: sha256-zgMdtOJbmtRSfTlrrg8njr11in2C7OAXLB+34V23jek=                                                                                                                                                                                        
            got:    sha256-BorJJWICgAWU7DrpDZJWifMnIYtGWldt/4S1VELwGJI=                                                                                                                                                                                        
error: 1 dependencies of derivation '/nix/store/pkn3asmczdcjb07cqssn9y63vgbjc1ja-caddy-2.9.0.drv' failed to build                                                                                                                                              
error: 1 dependencies of derivation '/nix/store/sdmx72030mqswj5i9sjrrmp4mny033d4-system-generators.drv' failed to build                                                                                                                                        
error: 1 dependencies of derivation '/nix/store/7dbcrs3hbwsn87nd6x77lcadi74gg3lx-etc.drv' failed to build                                                                                                                                                      
error: 1 dependencies of derivation '/nix/store/y6vbpmy6dnm1vy5ag8wjj7kj3f119m7i-nixos-system-webserver-test.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gi6g9gqa1sv2sa56cvqwmxaq52487hjh-nixos-system-webserver-test.drv' failed to build
error: 1 dependencies of derivation '/nix/store/74vsg9zjyjcxyh0dkdszmxil6kbkjcqk-nixos-test-driver-caddy.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5avv3aqkgipqpnkigbhgv2id215nrw75-vm-test-run-caddy.drv' failed to build
```
