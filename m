From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: substitute modules path
Date: Sun, 04 Feb 2024 15:46:58 +0000
Message-ID: <286112.rc1477346914@nixpkgs.nixlore.dev>
In-Reply-To: <286112.rc1477344457@nixpkgs.nixlore.dev>
References: <286112@nixpkgs.nixlore.dev> <286112.rc1477344457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286112#discussion_r1477346914
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -161,6 +161,9 @@ stdenv.mkDerivation rec {
>      sed -i '/qemufirmwaretest/d' tests/meson.build
>      sed -i '/qemuvhostusertest/d' tests/meson.build
>      sed -i '/qemuxml2xmltest/d' tests/meson.build
> +  '' + lib.optionalString isLinux ''
> +    substituteInPlace src/util/virpci.c \
> +      --replace '/lib/modules' '/run/current-system/kernel-modules/lib/modules'

Also this should possibly use `booted-system`, not `current-system`, otherwise the dir may not exist if Kernel version differs in current vs. booted. But that also means it may use “outdated” info, maybe? I haven’t really read into what libvirt is actually trying to do here, though.
