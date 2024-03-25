From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] redmine: Rework module and update package
Date: Mon, 25 Mar 2024 15:14:18 +0000
Message-ID: <298740.rc1537763644@nixpkgs.nixlore.dev>
In-Reply-To: <298740.rc1537733213@nixpkgs.nixlore.dev>
References: <298740@nixpkgs.nixlore.dev> <298740.rc1537733213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298740#discussion_r1537763644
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

Allowing null here also breaks the assertion in line 279
