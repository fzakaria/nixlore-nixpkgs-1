From: "Freax13" <Freax13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.dtc: fix build
Date: Tue, 09 Jul 2024 13:52:33 +0000
Message-ID: <309929.rc1670572676@nixpkgs.nixlore.dev>
In-Reply-To: <309929.patch.13efe012c484@nixpkgs.nixlore.dev>
References: <309929@nixpkgs.nixlore.dev> <309929.patch.13efe012c484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309929#discussion_r1670572676
X-GitHub-Login: Freax13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dtc/fixstatic.patch b/pkgs/development/compilers/dtc/fixstatic.patch
> @@ -0,0 +1,30 @@
> [...]
> +--- dtc-before/libfdt/meson.build	2024-05-07 15:58:14.070792700 -0300
> ++++ dtc-after/libfdt/meson.build	2024-05-07 15:58:46.543032425 -0300
> +@@ -27,7 +27,7 @@
> + 
> + link_args += version_script
> + libfdt = library(
> +-  'fdt', sources,
> ++  'fdt-so', sources,

Why is this needed? This breaks static builds for QEMU for me (though admittedly static builds for QEMU require other patches not yet on master anyway).
