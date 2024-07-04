From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Thu, 04 Jul 2024 09:39:45 +0000
Message-ID: <318727.rc1665440429@nixpkgs.nixlore.dev>
In-Reply-To: <318727.patch.90e07d3e559b@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.patch.90e07d3e559b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1665440429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seahub/default.nix b/pkgs/applications/networking/seahub/default.nix
> @@ -59,14 +55,21 @@ python.pkgs.buildPythonApplication rec {
> [...]
>      markdown
>      bleach
> +
> +    seaserv
>    ];
>  
> +  postPatch = ''
> +    sed -i -e "s/SEAFILE_VERSION = '6.3.3'/SEAFILE_VERSION = '${version}'/" seahub/settings.py

Please use substituteInPlace --replace-fail to notice when this no longer matches.
