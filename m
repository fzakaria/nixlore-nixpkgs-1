From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Mon, 14 Jul 2025 10:50:13 +0000
Message-ID: <422308.rc2204555443@nixpkgs.nixlore.dev>
In-Reply-To: <422308.patch.d4485a79a777@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev> <422308.patch.d4485a79a777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#discussion_r2204555443
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -191,9 +191,11 @@ lib.makeScope pkgs.newScope (
>              runHook preInstall
>  
>              mkdir -p $out/lib/php/extensions
> -            cp modules/${extName}.so $out/lib/php/extensions/${extName}.so
> +            if [ -f "modules/${extName}.so" ]; then

This is weird. Why is it needed?
