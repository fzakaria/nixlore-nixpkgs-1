From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sat, 24 May 2025 22:40:57 +0000
Message-ID: <394621.c2907257128@nixpkgs.nixlore.dev>
In-Reply-To: <394621@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#issuecomment-2907257128
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a prisma update. I think we would be better off just bundling the version of the `prisma-engine` that spliit uses rather than using the nixpkgs version which may be incompatible (as I think is currently the case). Here is some Nix code that downloads the Debian binaries and then uses auto-patchelf to convert them into a Nix derivation.

Unfortunately, we can't override the version on the nixpkgs version as it doesn't compile with Rust versions above 1.80.0. (this is an inference error on crate `time` caused by an API change in Rust 1.80.0; update `time` to version `>=0.3.35` by calling `cargo update`)

```nix
{ lib
, stdenv
, autoPatchelfHook
, fetchurl
, libgcc
, openssl
}:

let
  version = "5.9.1";
  # Hash corresponds to 5.9.1
  base = "https://binaries.prisma.sh/all_commits/23fdc5965b1e05fc54e5f26ed3de66776b93de64/debian-openssl-3.0.x/";

  hashes = {
    schema-engine = "sha256-Hv1AHZEijrV36mihK4+AEY6p6uGj/61Wh8e7i3qwOBw=";
    query-engine = "sha256-hE9CCGIAldgyLVRtyWqk3hxpe8E+IOCGPbIyNZ0RHfw=";
    "libquery_engine.so.node" = "sha256-Z4o6RDNP32m7Xbnw0HItKuMAv4ZVHGOulwGwZMC31bY=";
  };

  files = lib.mapAttrs
    (name: hash: fetchurl {
      url = "${base}${name}.gz";
      inherit hash;
    })
    hashes;

  unzipCommands = lib.mapAttrsToList (name: file: "gunzip -c ${file} > ${name}") files;
in
stdenv.mkDerivation {
  pname = "prisma-engines";
  inherit version;

  dontUnpack = true;

  nativeBuildInputs = [
    autoPatchelfHook
    libgcc
    openssl
  ];

  buildPhase = ''
    mkdir -p $out/{bin,lib}
    ${lib.concatLines unzipCommands}

    mv *.so.node $out/lib
    mv * $out/bin

    chmod +x $out/bin/*
  '';
}
```

You can save this in the same directory and then use ` prisma-engines = callPackage ./prisma-engines.nix { };` instead of including the nixpkgs version. You would need to update the `PRISMA_QUERY_ENGINE_LIBRARY` environment variable too as now it ends in `.so.node`.
