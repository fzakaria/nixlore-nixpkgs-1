From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Tue, 15 Jul 2025 12:12:21 +0000
Message-ID: <422308.rc2207313623@nixpkgs.nixlore.dev>
In-Reply-To: <422308.rc2204541543@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev> <422308.rc2204541543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#discussion_r2207313623
X-GitHub-Login: piotrkwiecinski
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

Lexbor and uri aren't 'loadable' modules. They don't generate .so files. They're more or less libs extracted to ext directory.

We need do find a different mechanism to include them.
