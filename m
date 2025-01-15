From: "0poss" <0poss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocamlPackages.eio_main: Unable to build without `ocamlPackages.uring` on linux and cannot override.
Date: Wed, 15 Jan 2025 15:06:36 +0000
Message-ID: <373872.c2593110103@nixpkgs.nixlore.dev>
In-Reply-To: <373872@nixpkgs.nixlore.dev>
References: <373872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373872#issuecomment-2593110103
X-GitHub-Login: 0poss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved this issue with the help of @erdnaxe. It seems to be a problem with all ocaml packages which results in needing to override the whole dependency chain of ocaml package for an overlay to apply. So for example, for building `ocamlPackages.wayland` without `io_uring`, you need to do something like
```nix
                nixpkgs.overlays = [
                  (self: super: {
                    ocamlPackages = super.ocamlPackages // {
                      eio = builtins.trace "eio" (
                        super.ocamlPackages.eio.override { inherit (self.ocamlPackages) buildDunePackage; }
                      );

                      eio_posix = builtins.trace "eio_posix" (
                        super.ocamlPackages.eio_posix.override { inherit (self.ocamlPackages) eio; }
                      );

                      eio_main = builtins.trace "eio_main" (
                        super.ocamlPackages.eio_main.override {
                          inherit (self.ocamlPackages) eio eio_posix eio_linux;
                          stdenv = super.stdenv // {
                            hostPlatform = super.stdenv.hostPlatform // {
                              isLinux = false;
                            };
                          };
                        }
                      );

                      wayland = builtins.trace "wayland" (
                        super.ocamlPackages.wayland.override { inherit (self.ocamlPackages) eio eio_main; }
                      );
                    };
                  })
                ];
```

Now that it is solved, it actually seems logical because of the line
`ocamlPackage = super.ocamlPackages // { ... }`, but at the same time it shouldn't be that complicated to override an ocaml package.
