From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Sun, 27 Apr 2025 05:04:29 +0000
Message-ID: <400351.rc2062236708@nixpkgs.nixlore.dev>
In-Reply-To: <400351.rc2061413592@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev> <400351.rc2061413592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#discussion_r2062236708
X-GitHub-Login: RossComputerGuy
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

Ok, I've dropped the commit which did that. We can figure something out later.
