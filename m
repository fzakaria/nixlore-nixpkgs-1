From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 03:29:36 +0000
Message-ID: <272380.rc1428664415@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.62d13413f428@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.62d13413f428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428664415
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mitm-cache/default.nix b/pkgs/build-support/mitm-cache/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "chayleaf";
> +    repo = "mitm-cache";
> +    rev = "6d43c4875f29c1abe21e665f15734ac8cd230c49";
> +    hash = "sha256-Yrgu+ILaIuoYlM3P/+Osn2nDxr9klBzQF/098CYiGEg=";
> +  };
> +
> +  cargoHash = "sha256-/H9Ls50fLnYb+S8dFKXPtDBDvrA305ezYZTQsAgGq3k=";

Was able to compile for `aarch64-darwin` after adding the `Security` framework

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, callPackage
, rustPlatform
, substituteAll
, openssl
, Security
}:

rustPlatform.buildRustPackage {
  pname = "mitm-cache";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "chayleaf";
    repo = "mitm-cache";
    rev = "6d43c4875f29c1abe21e665f15734ac8cd230c49";
    hash = "sha256-Yrgu+ILaIuoYlM3P/+Osn2nDxr9klBzQF/098CYiGEg=";
  };
  
  buildInputs = lib.optionals stdenv.isDarwin [
    Security
  ];

  cargoHash = "sha256-/H9Ls50fLnYb+S8dFKXPtDBDvrA305ezYZTQsAgGq3k=";
```
