From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 254.6 -> 255.2
Date: Thu, 23 Nov 2023 21:17:09 +0000
Message-ID: <265951.rc1403728650@nixpkgs.nixlore.dev>
In-Reply-To: <265951.rc1398524172@nixpkgs.nixlore.dev>
References: <265951@nixpkgs.nixlore.dev> <265951.rc1398524172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265951#discussion_r1403728650
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -189,6 +189,7 @@ let
>        "-Dsdl2=disabled" # required only to build examples, causes dependency loop
>        "-Drlimits-install=false" # installs to /etc, we won't use this anyway
>        "-Dcompress-offload=enabled"
> +      "-Dsystemd-system-unit-dir=${placeholder "out"}/lib/systemd"

AFAIU this is fixed by https://github.com/systemd/systemd/pull/30115 in 255-rc3
