From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.netbox-napalm-plugin: init at 0.3.1
Date: Fri, 17 Jan 2025 20:03:28 +0000
Message-ID: <374534.rc1920684352@nixpkgs.nixlore.dev>
In-Reply-To: <374534.patch.29a536380ee8@nixpkgs.nixlore.dev>
References: <374534@nixpkgs.nixlore.dev> <374534.patch.29a536380ee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374534#discussion_r1920684352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-napalm-plugin/default.nix b/pkgs/development/python-modules/netbox-napalm-plugin/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ napalm ];
> +
> +  nativeCheckInputs = [ netbox ];
> +
> +  postPatch = ''
> +    sed -i 's/napalm<5.0/napalm/' pyproject.toml

Please use substituteInPlace with --replace-fail
