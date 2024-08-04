From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fontmake: modernize and add optional dependencies
Date: Sun, 04 Aug 2024 19:52:50 +0000
Message-ID: <332298.rc1703372185@nixpkgs.nixlore.dev>
In-Reply-To: <332298.patch.16b81d14daf1@nixpkgs.nixlore.dev>
References: <332298@nixpkgs.nixlore.dev> <332298.patch.16b81d14daf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332298#discussion_r1703372185
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ttfautohint-py/default.nix b/pkgs/development/python-modules/ttfautohint-py/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    fonttools
> +  ];
> +
> +  pythonImportsCheck = [ "ttfautohint" ];
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };

Most likely not needed as the bot and `nix-update` works fine for Python modules.
