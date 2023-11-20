From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 254.6 -> 255.2
Date: Mon, 20 Nov 2023 01:00:52 +0000
Message-ID: <265951.rc1398540830@nixpkgs.nixlore.dev>
In-Reply-To: <265951.rc1398524172@nixpkgs.nixlore.dev>
References: <265951@nixpkgs.nixlore.dev> <265951.rc1398524172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265951#discussion_r1398540830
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

Well, `--define-variable` is [standard part of pkg-config](https://www.bassi.io/articles/2018/03/15/pkg-config-and-paths/) so I would argue https://github.com/systemd/systemd/commit/b0d3095fd6cc1791a38f57a1982116b4475244ba broke a public API.

But in the end, it depends on systemd’s policy – maybe they do not consider this part of their API promise. Though, they [accepted our fix](https://github.com/systemd/systemd/pull/18118) when they broke it in the past.

Personally, I would prefer applying your patch upstream and announcing the `root_prefix` for pkg-config override is deprecated, so that we have some time to fix it in projects installing service files.

Unfortunately, meson currently [does not support multiple `define_variable`](https://github.com/mesonbuild/meson/pull/10670) so projects will need to do something like this:

https://github.com/fwupd/fwupd/blob/b678ebeb0ae57c9b9c335db262996c4a8e8ff5c4/meson.build#L465-L469
