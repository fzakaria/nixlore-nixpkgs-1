From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] redmine: Rework module and update package
Date: Mon, 25 Mar 2024 14:57:21 +0000
Message-ID: <298740.rc1537733213@nixpkgs.nixlore.dev>
In-Reply-To: <298740.patch.ddd15dc2d92f@nixpkgs.nixlore.dev>
References: <298740@nixpkgs.nixlore.dev> <298740.patch.ddd15dc2d92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298740#discussion_r1537733213
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
> @@ -248,8 +254,8 @@ in
>          };
>  
>          minimagick_font_path = mkOption {
> -          type = types.str;
> -          default = "";
> +          type = types.nullOr types.str;
> +          default = null;

`minimagick_font_path` is later converted back to an empty string if it is null (using optionalString which returns an empty string if the condition is not met). I suggest keeping this to a string type.
