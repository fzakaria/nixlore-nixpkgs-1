From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Mon, 18 Aug 2025 07:09:45 +0000
Message-ID: <425219.rc2281488689@nixpkgs.nixlore.dev>
In-Reply-To: <425219.patch.fcaf5bdf1623@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev> <425219.patch.fcaf5bdf1623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#discussion_r2281488689
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -126,58 +153,17 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -  ];
> +  propogatedBuildInputs =
> +    with python3.pkgs;
> +    [
> +      pyqt6
> +      pyqt6-sip
> +      pyqt6-webengine
> +    ]

```suggestion
  dependencies = with python3Packages; [
    pyqt6
    pyqt6-sip
    pyqt6-webengine
  ];
```
