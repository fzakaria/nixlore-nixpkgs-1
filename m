From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildPython*: support fixed-point arguments
Date: Sat, 02 Dec 2023 18:10:08 +0000
Message-ID: <271387.rc1412848498@nixpkgs.nixlore.dev>
In-Reply-To: <271387.patch.db639b411544@nixpkgs.nixlore.dev>
References: <271387@nixpkgs.nixlore.dev> <271387.patch.db639b411544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271387#discussion_r1412848498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyspread/package.nix b/pkgs/by-name/py/pyspread/package.nix
> @@ -53,7 +47,7 @@ python3.pkgs.buildPythonApplication {
>        icon = "pyspread";
>        desktopName = "Pyspread";
>        genericName = "Spreadsheet";
> -      comment = "A Python-oriented spreadsheet application";
> +      comment = finalAttrs.meta.description;

Changes in meta should not trigger a rebuild.
