From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Mon, 18 Aug 2025 07:08:08 +0000
Message-ID: <425219.rc2281485327@nixpkgs.nixlore.dev>
In-Reply-To: <425219.patch.fcaf5bdf1623@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev> <425219.patch.fcaf5bdf1623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#discussion_r2281485327
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -66,19 +72,39 @@ let
> [...]
> +      '') pythonDeps
> +    ));
> +
> +    installPhase = ''bash $installCommandPath'';
>    };
>  in
> +
>  python3.pkgs.buildPythonApplication rec {

Have you tried using `python3Packages` here?
```suggestion
python3Packages.buildPythonApplication rec {
```
