From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] turbo: 2.4.2 -> 2.4.5-canary.4
Date: Mon, 17 Mar 2025 23:48:40 +0000
Message-ID: <389948.rc1999868049@nixpkgs.nixlore.dev>
In-Reply-To: <389948.patch.39e1e1c40b78@nixpkgs.nixlore.dev>
References: <389948@nixpkgs.nixlore.dev> <389948.patch.39e1e1c40b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389948#discussion_r1999868049
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
> @@ -63,20 +63,20 @@ rustPlatform.buildRustPackage rec {
> [...]
>      };
>    };
>  
>    meta = {
>      description = "High-performance build system for JavaScript and TypeScript codebases";
>      homepage = "https://turbo.build/";
> -    changelog = "https://github.com/vercel/turbo/releases/tag/v${version}";
> +    changelog = "https://github.com/vercel/turborepo/releases/tag/${toString finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/vercel/turborepo/releases/tag/${finalAttrs.src.tag}";
```
Why was it here originally? `tag` should already be a string.
