From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filesender: FIX: missing format definition.
Date: Mon, 03 Jun 2024 11:47:29 +0000
Message-ID: <316885.rc1624282243@nixpkgs.nixlore.dev>
In-Reply-To: <316885.patch.04c973335eee@nixpkgs.nixlore.dev>
References: <316885@nixpkgs.nixlore.dev> <316885.patch.04c973335eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316885#discussion_r1624282243
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filesender.md b/nixos/modules/services/web-apps/filesender.md
> @@ -9,6 +9,9 @@ FileSender uses [SimpleSAMLphp](https://simplesamlphp.org/) for authentication,
>  Minimal working instance of FileSender that uses password-authentication would look like this:
>  
>  ```nix
> +let
> +  format = pkgs.formats.php { finalVariable = "config"; };

You can omit `finalVariable` because we're using `format` only for `lib` helpers.
