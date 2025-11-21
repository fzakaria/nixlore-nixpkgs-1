From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Fri, 21 Nov 2025 09:14:55 +0000
Message-ID: <422308.rc2549054296@nixpkgs.nixlore.dev>
In-Reply-To: <422308.rc2549047285@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev> <422308.rc2549047285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#discussion_r2549054296
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -133,7 +133,7 @@ let
>                    type = "${lib.optionalString (ext.zendExtension or false) "zend_"}extension";
>                  in
>                  lib.nameValuePair extName {
> -                  text = "${type}=${ext}/lib/php/extensions/${extName}.so";
> +                  text = lib.optionalString (lib.pathExists "${ext}/lib/php/extensions/${extName}.so") "${type}=${ext}/lib/php/extensions/${extName}.so";

You're right... going to update this accordingly by adding a new extension attribute. Do you have a better suggestion?
