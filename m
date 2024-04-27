From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shiori: 1.5.5 -> 1.7.0
Date: Sat, 27 Apr 2024 15:58:58 +0000
Message-ID: <307123.rc1581851435@nixpkgs.nixlore.dev>
In-Reply-To: <307123.rc1581749257@nixpkgs.nixlore.dev>
References: <307123@nixpkgs.nixlore.dev> <307123.rc1581749257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307123#discussion_r1581851435
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/shiori.nix b/nixos/modules/services/web-apps/shiori.nix
> @@ -8,7 +8,12 @@ in {
> [...]
>        enable = mkEnableOption "Shiori simple bookmarks manager";
>  
> -      package = mkPackageOption pkgs "shiori" { };
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.shiori;
> +        defaultText = literalExpression "pkgs.shiori";
> +        description = "The Shiori package to use.";

Oh, I didn't based this change on the most resent commit on unstable, I figured there was a reason for it, but I read the docu and indeed that's the better option!
