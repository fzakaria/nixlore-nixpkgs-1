From: "luisnquin" <luisnquin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Mon, 22 Jul 2024 19:58:18 +0000
Message-ID: <328519.rc1687075777@nixpkgs.nixlore.dev>
In-Reply-To: <328519.rc1685107400@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.rc1685107400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1687075777
X-GitHub-Login: luisnquin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/package.nix b/pkgs/by-name/en/encore/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-71vzo52vV4VilBnLZxIWDKIY08rfTavMZ57qgi4pip8=";
> +  };
> +
> +  doCheck = true;
> +
> +  subPackages =
> +    [ "cli/cmd/encore" "cli/cmd/git-remote-encore" "cli/cmd/tsbundler-encore" ];

@afh I managed to get it working with some workarounds but it looks completely weird to me, it doesn't complain about a missing _cargo hash_

```nix
{
  rustPlatform,
  pkg-config,
  protobuf,
  encoreSrc,
  openssl,
  version,
  ...
}: let
  cargoLockFile = builtins.path {
    name = "tsparser-encore-cargo-lock";
    path = ./tsparser-Cargo.lock;
  };
in
  rustPlatform.buildRustPackage {
    pname = "tsparser-encore";
    version = version;

    src = encoreSrc;

    patchPhase = ''
      runHook prePatch

      rm -rf tsparser/Cargo.lock
      cp ${cargoLockFile} Cargo.lock

      rm -rf runtimes

      substituteInPlace Cargo.toml \
        --replace 'members = ["runtimes/core", "runtimes/js", "tsparser"]' 'members = ["tsparser"]' \

      substituteInPlace tsparser/src/bin/tsparser-encore.rs \
        --replace 'Some(err) => err.0.as_str(),' 'Some(err) => err.0.clone(),'

      substituteInPlace tsparser/src/bin/tsparser-encore.rs \
        --replace 'None => &format!("{:?}", err),' 'None => format!("{:?}", err),'

      runHook postPatch
    '';

    preBuild = ''
      export PROTOC="${protobuf}/bin/protoc"
    '';

    buildAndTestSubdir = "tsparser";

    nativeBuildInputs = [
      pkg-config
      openssl
    ];

    buildInputs = [
      protobuf
    ];

    doCheck = false;

    cargoLock = {
      lockFile = cargoLockFile;
      outputHashes = {
        "ast_node-0.9.5" = "sha256-EQGbqlwINoCgWEblUyuRcrxwg29K4tYpexhmGHPY15Q=";
        "postgres-protocol-0.6.6" = "sha256-1acUGWeNOqIteie78++U+g7ghBTsOLUzSRZ2AQlDbXA=";
      };
    };
  }
```
