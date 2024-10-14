From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.home-assistant-chip-*: build from source
Date: Mon, 14 Oct 2024 09:46:19 +0000
Message-ID: <348149.rc1799098278@nixpkgs.nixlore.dev>
In-Reply-To: <348149.patch.28706f247930@nixpkgs.nixlore.dev>
References: <348149@nixpkgs.nixlore.dev> <348149.patch.28706f247930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348149#discussion_r1799098278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
> @@ -0,0 +1,267 @@
> [...]
> +      saturatedDependencyList = lib.filter (drv: drv ? dist) (saturateDependencyList dependencies);
> +    in
> +    lib.concatMapStringsSep " " (dep: "file://${dep.dist}") saturatedDependencyList;
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    gn --root=. gen --check --fail-on-unused-args out '--args=chip_project_config_include_dirs=["//.."] chip_crypto="boringssl" enable_rtti=true chip_config_memory_debug_checks=false chip_config_memory_debug_dmalloc=false chip_mdns="minimal" chip_minmdns_default_policy="libnl" chip_python_version="${lib.versions.majorMinor python3.version}" chip_python_platform_tag="any" chip_python_package_prefix="home-assistant-chip" custom_toolchain="custom" target_cc="${stdenv.cc.targetPrefix}cc" target_cxx="${stdenv.cc.targetPrefix}c++" target_ar="${stdenv.cc.targetPrefix}ar"'

Lets split this up into multiple lines
