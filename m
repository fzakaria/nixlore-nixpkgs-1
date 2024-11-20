From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.orange3: setup direct dependencies to fetch from GitHub + bump
Date: Wed, 20 Nov 2024 08:56:56 +0000
Message-ID: <354279.rc1849879919@nixpkgs.nixlore.dev>
In-Reply-To: <354279.rc1847888683@nixpkgs.nixlore.dev>
References: <354279@nixpkgs.nixlore.dev> <354279.rc1847888683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354279#discussion_r1849879919
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trubar/default.nix b/pkgs/development/python-modules/trubar/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    pyyaml
> +  ];
> +
> +  pythonImportsCheck = [ "trubar" ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  passthru.updateScript = gitUpdater { };

Actually, I think that specifying the updater is useless for packages under `python3Packages` as they all inherit an updater (`nix-update-script` I think) by default.

Hence, I would actually get rid of those.
Maybe @mweinelt can confirm.
