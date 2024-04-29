From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.netbox-qrcode: init at 0.0.11
Date: Mon, 29 Apr 2024 16:05:57 +0000
Message-ID: <301273.rc1583345550@nixpkgs.nixlore.dev>
In-Reply-To: <301273.patch.c82191d848e7@nixpkgs.nixlore.dev>
References: <301273@nixpkgs.nixlore.dev> <301273.patch.c82191d848e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301273#discussion_r1583345550
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-qrcode/default.nix b/pkgs/development/python-modules/netbox-qrcode/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    qrcode
> +    pillow
> +  ];
> +
> +  # Can't use pythonImportsCheck since it calls some netbox specific modules

This can be fixed by using something like this.

https://github.com/NixOS/nixpkgs/pull/307786/files#diff-072632e3ed06eb61f815f4a38e9b79d1b9ed364add98c18ac0ccb704f1a104ceR23-R29
