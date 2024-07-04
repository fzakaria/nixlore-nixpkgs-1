From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Thu, 04 Jul 2024 04:18:00 +0000
Message-ID: <303758.rc1665092375@nixpkgs.nixlore.dev>
In-Reply-To: <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1665092375
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    "-DSYSCONFDIR=etc"
> +    "-DLOCALSTATEDIR=var"
> +    "-DGVM_SYSCONF_DIR=etc/gvm"
> +    "-DSYSTEMD_SERVICE_DIR=lib/systemd/system"
> +  ];
> +
> +  postBuilPhase = ''
> +    ln -s $out/lib/systemd/system/gvmd.service $out/etc/systemd/system/multi-user.target.wants/gvmd.service

Not sure about this, but should not be needed?
