From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdmd: init at 0.1.0-unstable-2024-05-30
Date: Sun, 28 Jul 2024 08:33:32 +0000
Message-ID: <330572.rc1694179230@nixpkgs.nixlore.dev>
In-Reply-To: <330572.rc1694152424@nixpkgs.nixlore.dev>
References: <330572@nixpkgs.nixlore.dev> <330572.rc1694152424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330572#discussion_r1694179230
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdmd/package.nix b/pkgs/by-name/gd/gdmd/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    gdc
> +    perl
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace dmd-script \
> +      --subst-var-by gdc_dir ${gdc}/bin
> +  '';

Ah, it's a function you can import by adding it to the package arguments.
