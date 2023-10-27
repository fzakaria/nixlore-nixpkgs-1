From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: use go 1.20, 1.21 is too new
Date: Fri, 27 Oct 2023 20:02:42 +0000
Message-ID: <263841.rc1374996861@nixpkgs.nixlore.dev>
In-Reply-To: <263841@nixpkgs.nixlore.dev>
References: <263841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263841#discussion_r1374996861
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
> @@ -1,11 +1,11 @@
>  { lib
>  , stdenv
> -, buildGoModule
> +, buildGo120Module # https://github.com/cloudflare/cloudflared/issues/1054

I think preferred way, is to override in all-packages.nix

this is also preferred way post migration to by-name package location https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults
