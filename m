From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fontmake: modernize and add optional dependencies
Date: Sun, 04 Aug 2024 20:04:36 +0000
Message-ID: <332298.rc1703376315@nixpkgs.nixlore.dev>
In-Reply-To: <332298.rc1703372185@nixpkgs.nixlore.dev>
References: <332298@nixpkgs.nixlore.dev> <332298.rc1703372185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332298#discussion_r1703376315
X-GitHub-Login: jopejoe1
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

I like being more explicit about updater scripts.
