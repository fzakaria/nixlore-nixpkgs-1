From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Mon, 14 Jul 2025 10:44:15 +0000
Message-ID: <422308.rc2204541543@nixpkgs.nixlore.dev>
In-Reply-To: <422308.patch.d4485a79a777@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev> <422308.patch.d4485a79a777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#discussion_r2204541543
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -444,10 +446,26 @@ lib.makeScope pkgs.newScope (
>                { name = "dba"; }
>                {
>                  name = "dom";
> -                buildInputs = [ libxml2 ];
> +                buildInputs =
> +                  let
> +                    lexbor = mkExtension {

Why not put the extension to top-level? It should be also needed by URI parser eventually: https://github.com/php/php-src/commit/7f59fccd523c3cf3c2ce5b65f9ac9c2b0e548401
