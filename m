From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffado: Remove Qt dependency
Date: Sat, 06 Jul 2024 13:39:03 +0000
Message-ID: <306407.rc1667368726@nixpkgs.nixlore.dev>
In-Reply-To: <306407.rc1665507837@nixpkgs.nixlore.dev>
References: <306407@nixpkgs.nixlore.dev> <306407.rc1665507837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306407#discussion_r1667368726
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
> @@ -41,43 +45,32 @@ mkDerivation rec {
> [...]
> -    which
> -    python
> -    python.pkgs.pyqt5
> -    wrapQtAppsHook
> -  ];
> +  nativeBuildInputs =
> +    [
> +      (scons.override { python3Packages = python311.pkgs; })

Cool. Can you add a comment for that so whoever updates this next knows to remove it?
