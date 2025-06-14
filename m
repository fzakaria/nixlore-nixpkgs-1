From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sat, 14 Jun 2025 10:09:26 +0000
Message-ID: <403839.rc2146807407@nixpkgs.nixlore.dev>
In-Reply-To: <403839.rc2134621521@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.rc2134621521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2146807407
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -483,44 +511,44 @@ let
> [...]
> +        let
> +          mkModuleGraph = structuredModule: {
> +            disabled = isDisabled structuredModule;
> +            inherit (structuredModule) key;
> +            imports = map mkModuleGraph structuredModule.modules;
> +          };
> +        in
> +        lib.pipe structuredModules [

Okay, I'm looking forward to `|>`. Removed.
