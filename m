From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: remove most --replace usages
Date: Tue, 08 Jul 2025 14:15:06 +0000
Message-ID: <420365.rc2192654621@nixpkgs.nixlore.dev>
In-Reply-To: <420365.patch.00d0ced332d7@nixpkgs.nixlore.dev>
References: <420365@nixpkgs.nixlore.dev> <420365.patch.00d0ced332d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420365#discussion_r2192654621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix
> @@ -48,7 +48,7 @@ buildPythonPackage rec {
>    postPatch = ''
>      find blivet -name '*.py' | while IFS= read -r i ; do
>        substituteInPlace "$i" \
> -        --replace \
> +        --replace-quiet \
>            'gi.require_version("BlockDev",' \

nit: we could grep for this string instead.
