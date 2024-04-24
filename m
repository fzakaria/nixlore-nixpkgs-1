From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uxsim: init at 1.1.1
Date: Wed, 24 Apr 2024 14:43:34 +0000
Message-ID: <305902.rc1578016806@nixpkgs.nixlore.dev>
In-Reply-To: <305902.rc1577610471@nixpkgs.nixlore.dev>
References: <305902@nixpkgs.nixlore.dev> <305902.rc1577610471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305902#discussion_r1578016806
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uxsim/default.nix b/pkgs/development/python-modules/uxsim/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +
> +  # QT_PLUGIN_PATH is required to be set for the program to produce its images
> +  # our patch sets it to $NIX_QT_PLUGIN_PATH if QT_PLUGIN_PATH is not set
> +  # and here we replace this string with the actual path to qt plugins
> +  postInstall = ''
> +    substituteInPlace $out/${python3.sitePackages}/uxsim/__init__.py \
> +      --replace-warn '$NIX_QT_PLUGIN_PATH' '${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}'

an oversight I forgot to fix, ty!
