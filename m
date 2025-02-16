From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce.thunar-vcs-plugin: init at 0.3.0
Date: Sun, 16 Feb 2025 15:12:58 +0000
Message-ID: <382545.c2661475667@nixpkgs.nixlore.dev>
In-Reply-To: <382545@nixpkgs.nixlore.dev>
References: <382545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382545#issuecomment-2661475667
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! A few suggestions:

- There is no need to run `./autogen.sh`, since `xfce4-dev-tools` contains a [setup-hook](https://github.com/NixOS/nixpkgs/blob/f170c23e25d49aa5bc26b70cb3058ad461668490/pkgs/desktops/xfce/core/xfce4-dev-tools/setup-hook.sh) that already triggers `xdt-autogen`.
- There are various [optional dependencies](https://github.com/xfce-mirror/thunar-vcs-plugin/blob/6253dcb2166b7abae725080408ff2e8d1103e1c5/configure.ac#L84) that are not included here, I checked some of the distro packaging [1](https://packages.debian.org/sid/source/thunar-vcs-plugin) [2](https://src.fedoraproject.org/rpms/thunar-vcs-plugin/blob/rawhide/f/thunar-vcs-plugin.spec) and I guess having them enabled is probably fine (you can grep for `not found` and `disabled` in the build logs).

I will try to test this later.
