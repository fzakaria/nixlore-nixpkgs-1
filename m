From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bark: unstable-2023-08-22 -> 0.6.0
Date: Fri, 06 Sep 2024 01:44:02 +0000
Message-ID: <339928.rc1746377459@nixpkgs.nixlore.dev>
In-Reply-To: <339928.r2284416162@nixpkgs.nixlore.dev>
References: <339928@nixpkgs.nixlore.dev> <339928.r2284416162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339928#discussion_r1746377459
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/bark/default.nix b/pkgs/tools/audio/bark/default.nix
> @@ -1,22 +1,45 @@
> [...]
> +    hash = "sha256-JaUIWGCYhasM0DgqL+DiG2rE1OWVg/N66my/4RWDN1E=";
> +  };
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "bark";
> +  inherit version src;
> +  cargoLock = {
> +    lockFile = "${src}/Cargo.lock";

This is an IFD, you'll have to copy the Cargo.lock locally and then write

```suggestion
    lockFile = ./Cargo.lock;
```
