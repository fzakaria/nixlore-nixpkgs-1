From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.orange3: setup direct dependencies to fetch from GitHub + bump
Date: Tue, 19 Nov 2024 23:49:52 +0000
Message-ID: <354279.rc1849310835@nixpkgs.nixlore.dev>
In-Reply-To: <354279.rc1847888683@nixpkgs.nixlore.dev>
References: <354279@nixpkgs.nixlore.dev> <354279.rc1847888683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354279#discussion_r1849310835
X-GitHub-Login: lucasew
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

Simpler, and the actual code is in nixpkgs already. BTW there is a generic updater that you can setup by just giving a command that list the versions available
