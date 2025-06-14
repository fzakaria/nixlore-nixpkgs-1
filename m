From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sat, 14 Jun 2025 10:09:05 +0000
Message-ID: <403839.rc2146807317@nixpkgs.nixlore.dev>
In-Reply-To: <403839.rc2134620771@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.rc2134620771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2146807317
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -483,44 +511,44 @@ let
> [...]
> +
>      in
>      modulesPath: initialModules: args:
> -    filterModules modulesPath (collectStructuredModules unknownModule "" initialModules args);
> +    let
> +      inherit (collectStructuredModules unknownModule "" initialModules args) disabled modules;
> +      isDisabled' = isDisabled modulesPath disabled;
> +    in

Okay, bindings removed.
