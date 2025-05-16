From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-user-share: build in release mode
Date: Fri, 16 May 2025 20:30:47 +0000
Message-ID: <407667.rc2093642209@nixpkgs.nixlore.dev>
In-Reply-To: <407667.patch.0e6b003828f9@nixpkgs.nixlore.dev>
References: <407667@nixpkgs.nixlore.dev> <407667.patch.0e6b003828f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407667#discussion_r2093642209
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-user-share/package.nix b/pkgs/by-name/gn/gnome-user-share/package.nix
> @@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-Dmodules_path=${apacheHttpd}/modules"
>      "-Dsystemduserunitdir=${placeholder "out"}/etc/systemd/user"
>    ];
> +  mesonBuildType = "release";

Hmm, I guess, ideally, cargo would also have `plain` profile and the build script would detect `buildtype=plain` and then call `cargo build --plain`, leaving the rustc optimization-related build flags entirely up to stdenv.

https://github.com/GNOME/gnome-user-share/blob/a31d3ca987ed80e223a4003d49063ffdb91a1b17/src/meson.build#L20

But I suppose, switching to `release` is fine, as there is no C code built by Meson in the project, that would be affected.
