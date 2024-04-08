From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix: remove wrapper
Date: Mon, 08 Apr 2024 17:53:26 +0000
Message-ID: <302623.rc1556205348@nixpkgs.nixlore.dev>
In-Reply-To: <302623.patch.525dc0535f4c@nixpkgs.nixlore.dev>
References: <302623@nixpkgs.nixlore.dev> <302623.patch.525dc0535f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302623#discussion_r1556205348
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/helix/default.nix b/pkgs/applications/editors/helix/default.nix
> @@ -14,7 +14,11 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-THzPUVcmboVJHu3rJ6rev3GrkNilZRMlitCx7M1+HBE=";
>  
> -  nativeBuildInputs = [ git installShellFiles makeWrapper ];
> +  nativeBuildInputs = [ git installShellFiles ];
> +
> +  preBuild = ''

You can directly use
```nix
env.HELIX_DEFAULT_RUNTIME="${placeholder out}/lib/runtime"
```
