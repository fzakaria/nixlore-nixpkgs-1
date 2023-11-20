From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 254.6 -> 255.2
Date: Mon, 20 Nov 2023 00:02:37 +0000
Message-ID: <265951.rc1398524172@nixpkgs.nixlore.dev>
In-Reply-To: <265951@nixpkgs.nixlore.dev>
References: <265951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265951#discussion_r1398524172
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -189,6 +189,7 @@ let
>        "-Dsdl2=disabled" # required only to build examples, causes dependency loop
>        "-Drlimits-install=false" # installs to /etc, we won't use this anyway
>        "-Dcompress-offload=enabled"
> +      "-Dsystemd-system-unit-dir=${placeholder "out"}/lib/systemd"

[This change](https://github.com/systemd/systemd/commit/b0d3095fd6cc1791a38f57a1982116b4475244ba#diff-3dce99316f44198c53d8147020aaca9c8931b5248587c64c098fdcef8ed4da03) appears to cause a regression in overridability, which we previously restored in https://github.com/systemd/systemd/commit/60bce7c6d9606185114df1bdcd5ea100407688b8.

Many projects have been overriding `root_prefix` and will now be broken:
https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/blob/e35655b364d32fce787cd3980c876f3946f82192/meson.build#L204
