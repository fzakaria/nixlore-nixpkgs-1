From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: 0.11.9 -> 0.13.2
Date: Wed, 16 Jul 2025 01:25:22 +0000
Message-ID: <423662.rc2209013295@nixpkgs.nixlore.dev>
In-Reply-To: <423662.patch.b9b371c2e1f6@nixpkgs.nixlore.dev>
References: <423662@nixpkgs.nixlore.dev> <423662.patch.b9b371c2e1f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423662#discussion_r2209013295
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -8,17 +8,21 @@
> [...]
>      repo = "television";
>      tag = finalAttrs.version;
> -    hash = "sha256-9ug3MFBAvdOpA7Cw5eqCjS2gWK0InqlfUAOItE0o40s=";
> +    hash = "sha256-J4z0QKw4P2auIbp6SU+XsA/hCJJCN5WUIVwZJAICSrs=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace tests/common/mod.rs --replace-fail './target/debug/tv' '${finalAttrs.bin}/tv'

```suggestion
    substituteInPlace tests/common/mod.rs --replace-fail './target/debug/tv' './target/${rustPlatform.cargoInstallHook.targetSubdirectory}/debug/tv'
```
