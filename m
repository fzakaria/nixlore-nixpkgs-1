From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changeme: init at 1.2.3
Date: Thu, 18 Jul 2024 09:19:16 +0000
Message-ID: <325188.rc1682505860@nixpkgs.nixlore.dev>
In-Reply-To: <325188.patch.e04f1a7f3d60@nixpkgs.nixlore.dev>
References: <325188@nixpkgs.nixlore.dev> <325188.patch.e04f1a7f3d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325188#discussion_r1682505860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/changeme/package.nix b/pkgs/by-name/ch/changeme/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +
> +  checkPhase = ''
> +    # allow to find the module helper during the test run
> +    export PYTHONPATH=$PYTHONPATH:$PWD/tests
> +    py.test changeme/tests

Please rely on pytestCheckHook and move the export to preCheck
