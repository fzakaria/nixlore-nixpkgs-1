From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tensorflow and grpcio
Date: Wed, 24 Jul 2024 13:02:19 +0000
Message-ID: <329378.c2247861665@nixpkgs.nixlore.dev>
In-Reply-To: <329378@nixpkgs.nixlore.dev>
References: <329378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329378#issuecomment-2247861665
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a duplicate of https://github.com/NixOS/nixpkgs/issues/323965 and has been a pain point for months, see https://github.com/NixOS/nixpkgs/pull/286125#issuecomment-1956370973 and https://github.com/NixOS/nixpkgs/pull/266467#discussion_r1546203656.

Replacing `tensorflow` with `tensorflow-bin` suffices. This is probably the simplest and easiest solution.

> I guess applying the tensorflow overrides to `grpcio`, `grpc` and
> `protobuf` globally within my nixpkgs would solve the collision,
> assuming that the overrides don't spawn other errors with other
> packages, but that doesn't seem like a very stable solution.

If you really want to do a source build, then the simplest way is to override torch with the tensorflow overrides, which has the advantage of only modifying torch, but has the disadvantage of manually finding the conflicting dependencies. 

https://github.com/NixOS/nixpkgs/blob/68c9ed8bbed9dfce253cc91560bf9043297ef2fe/pkgs/top-level/python-packages.nix#L15192-L15236

A flake is given below. Note that this requires recompiling torch (but not tensorflow) which took ~50 minutes on my laptop.

```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      # see tensorflow-build in pkgs/top-level/python-packages.nix
      self = pkgs.python311Packages;
      compat = rec {
        protobufTF = pkgs.protobuf_21.override {
          abseil-cpp = pkgs.abseil-cpp_202301;
        };
        grpcTF = (pkgs.grpc.overrideAttrs (
          oldAttrs: rec {
            version = "1.27.3";
            src = pkgs.fetchFromGitHub {
              owner = "grpc";
              repo = "grpc";
              rev = "v${version}";
              hash = "sha256-PpiOT4ZJe1uMp5j+ReQulC9jpT0xoR2sAl6vRYKA0AA=";
              fetchSubmodules = true;
            };
            patches = [ ];
            postPatch = ''
              sed -i "s/-std=c++11/-std=c++17/" CMakeLists.txt
              echo "set(CMAKE_CXX_STANDARD 17)" >> CMakeLists.txt
            '';
          }
        )
        ).override {
          protobuf = protobufTF;
        };
        protobuf-pythonTF = self.protobuf.override {
          protobuf = protobufTF;
        };
        grpcioTF = self.grpcio.override {
          protobuf = protobufTF;
          grpc = grpcTF;
        };
        tensorboard-plugin-profileTF = self.tensorboard-plugin-profile.override {
          protobuf = protobuf-pythonTF;
        };
        tensorboardTF = self.tensorboard.override {
          grpcio = grpcioTF;
          protobuf = protobuf-pythonTF;
          tensorboard-plugin-profile = tensorboard-plugin-profileTF;
        };
      };
      torch = self.torch.override {
        tensorboard = compat.tensorboardTF;
        protobuf = compat.protobuf-pythonTF;
      };
    in
    {
      devShell.${system} = pkgs.mkShell {
        packages = [
          (pkgs.python311.withPackages (ps: [
            ps.tensorflow
            torch
          ]))
        ];
      };
    };
}
```

A more sophisticated approach uses `pkgs.python311Packages.overrideScope` to create an alternative universe with the tensorflow overrides (this is what I do to package [gpjax](https://github.com/stephen-huan/maipkgs/blob/master/pkgs/default.nix) in [maipkgs](https://github.com/stephen-huan/maipkgs/blob/ecae77f78420f9248514653a25dcb7d17617a427/flake.nix#L21-L28) for example). I reverted the modifications to `google-auth` to maintain exactly the same behavior as the previous flake; although `google-auth` only uses `grpcio` in `nativeCheckInputs`, by default nix is _input-addressed_ rather than _content-addressed_, so this changes the hash and therefore causes rebuilds. The advantage of this flake is that tensorflow's overrides are automatically propagated to every python package while being localized to `python3Packages'`, i.e., much more fine-grain than a nixpkgs override. 

```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      # see tensorflow-build in pkgs/top-level/python-packages.nix
      compat = rec {
        protobuf = pkgs.protobuf_21.override {
          abseil-cpp = pkgs.abseil-cpp_202301;
        };
        grpc = (pkgs.grpc.overrideAttrs (
          oldAttrs: rec {
            version = "1.27.3";
            src = pkgs.fetchFromGitHub {
              owner = "grpc";
              repo = "grpc";
              rev = "v${version}";
              hash = "sha256-PpiOT4ZJe1uMp5j+ReQulC9jpT0xoR2sAl6vRYKA0AA=";
              fetchSubmodules = true;
            };
            patches = [ ];
            postPatch = ''
              sed -i "s/-std=c++11/-std=c++17/" CMakeLists.txt
              echo "set(CMAKE_CXX_STANDARD 17)" >> CMakeLists.txt
            '';
          }
        )
        ).override {
          inherit protobuf;
        };
      };
      python3Packages' = pkgs.python311Packages.overrideScope (final: prev: {
        protobuf = prev.protobuf.override {
          inherit (compat) protobuf;
        };
        grpcio = prev.grpcio.override {
          inherit (compat) protobuf grpc;
        };
        # probably unnecessary
        google-auth = prev.google-auth.override {
          grpcio = prev.grpcio.override {
            inherit (prev) protobuf;
          };
        };
      });
      python' = python3Packages'.python.override {
        packageOverrides = final: prev: python3Packages';
        self = python';
      };
    in
    {
      devShell.${system} = pkgs.mkShell {
        packages = [
          (python'.withPackages (ps: with ps; [
            tensorflow
            torch
          ]))
        ];
      };
    };
}
```

Unfortunately both flakes require recompiling torch which is quite expensive. In terms of a nixpkgs PR, we should probably export `tensorboardTF` as what is currently called `tensorboard` (right now `tensorflow` and `tensorboard` conflict, which is quite surprising). That itself is not sufficient, as e.g. `orbax-checkpoint` conflicts through `protobuf`. I can only think of exposing the `*TF` packages in `compat` at the top level and manually overwriting machine learning packages that are commonly used with tensorflow, but this is obviously not ideal.

> Is there some way to let the colliding packages coexist within the environment?

Not as far as I know; apparently this is an inherent limitation of python. The [manual](https://nixos.org/manual/nixpkgs/stable/#using-pythonrelaxdepshook) says

> We also cannot package multiple versions of the same package since this may cause conflicts in `PYTHONPATH`.
