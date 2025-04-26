From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Sat, 26 Apr 2025 15:55:35 +0000
Message-ID: <400351.rc2061413592@nixpkgs.nixlore.dev>
In-Reply-To: <400351.patch.14386224a137@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev> <400351.patch.14386224a137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#discussion_r2061413592
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -206,7 +206,11 @@ let
> [...]
>        ) pkgs;
>  
> -  aliases = self: super: lib.optionalAttrs config.allowAliases (import ./aliases.nix lib self super);
> +  aliases = mkOptionalOverlay {
> +    configOption = "allowAliases";
> +    type = "package";
> +    overlay = import ./aliases.nix lib;
> +  };

Given how simple this was before I'm not sure the quite complex mkOptionalOverlay function is worth it?
