From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yamlfix: fix build
Date: Tue, 11 Feb 2025 11:27:00 +0000
Message-ID: <381031.rc1950674854@nixpkgs.nixlore.dev>
In-Reply-To: <381031.rc1950624477@nixpkgs.nixlore.dev>
References: <381031@nixpkgs.nixlore.dev> <381031.rc1950624477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381031#discussion_r1950674854
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlfix/default.nix b/pkgs/development/python-modules/yamlfix/default.nix
> @@ -12,6 +12,17 @@
> [...]
>  }:
> +let
> +  maison143 = maison.overridePythonAttrs (old: rec {
> +    version = "1.4.3";
> +    src = fetchFromGitHub {
> +      owner = "dbatten5";
> +      repo = "maison";
> +      tag = "v{version}";

Whoops, fixed! Thank you for the catch.

What do you mean by regenerate hash however? I got the hash as it was from a67fb7dd7822e7bd17dc3e6df85b52aa728bd0d8 which was the 1.4.3 version.
