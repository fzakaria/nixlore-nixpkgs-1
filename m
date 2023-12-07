From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: Replace vendored Qt plugins with symlinks
Date: Thu, 07 Dec 2023 21:31:05 +0000
Message-ID: <271923.rc1419682520@nixpkgs.nixlore.dev>
In-Reply-To: <271923.rc1413462413@nixpkgs.nixlore.dev>
References: <271923@nixpkgs.nixlore.dev> <271923.rc1413462413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271923#discussion_r1419682520
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -252,14 +252,29 @@ backendStdenv.mkDerivation rec {
> [...]
>        # TODO: don't copy, come up with a symlink-based "merge"
>      ''
>        rsync ${lib.getLib qt6Packages.qtimageformats}/lib/qt-6/plugins/ $out/host-linux-x64/Plugins/ -aP
>      ''}
> +      ${lib.optionalString (lib.versionAtLeast version "12")
> +      # Use Qt plugins built by Nix.
> +    ''
> +      for qtdir in imageformats platforms tls wayland-graphics-integration-client xcbglintegrations; do

It turns out I can get this by globbing, good point, fixed!
