From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.orange3: setup direct dependencies to fetch from GitHub + bump
Date: Tue, 19 Nov 2024 08:30:10 +0000
Message-ID: <354279.rc1847888683@nixpkgs.nixlore.dev>
In-Reply-To: <354279.patch.15a958efc7a4@nixpkgs.nixlore.dev>
References: <354279@nixpkgs.nixlore.dev> <354279.patch.15a958efc7a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354279#discussion_r1847888683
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

Why not `nix-update-script` ?
