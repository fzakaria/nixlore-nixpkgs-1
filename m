From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bat: fix settings type handling
Date: Sun, 23 Mar 2025 20:04:21 +0000
Message-ID: <392495.rc2009214861@nixpkgs.nixlore.dev>
In-Reply-To: <392495.rc2009213920@nixpkgs.nixlore.dev>
References: <392495@nixpkgs.nixlore.dev> <392495.rc2009213920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392495#discussion_r2009214861
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bat.nix b/nixos/modules/programs/bat.nix
> @@ -26,6 +26,14 @@ let
>    settingsFormat = pkgs.formats.keyValue { listsAsDuplicateKeys = true; };
>    inherit (settingsFormat) generate type;
>  
> +  recursiveToString = value:
> +    if isList value then
> +      map recursiveToString value
> +    else if builtins.isBool value then

sure
