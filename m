From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.netbox-qrcode: init at 0.0.15
Date: Sat, 04 Jan 2025 23:49:30 +0000
Message-ID: <369931.rc1903170126@nixpkgs.nixlore.dev>
In-Reply-To: <369931.patch.148024f89349@nixpkgs.nixlore.dev>
References: <369931@nixpkgs.nixlore.dev> <369931.patch.148024f89349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369931#discussion_r1903170126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-qrcode/default.nix b/pkgs/development/python-modules/netbox-qrcode/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    pillow
> +  ];
> +
> +  nativeCheckInputs = [ netbox ];
> +
> +  preFixup = ''
> +    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
> +  '';

pythonImportsCheck is missing. You probably want to copy the pattern from the other netbox plugins
