From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: Replace vendored Qt plugins with symlinks
Date: Mon, 04 Dec 2023 07:27:56 +0000
Message-ID: <271923.rc1413462413@nixpkgs.nixlore.dev>
In-Reply-To: <271923@nixpkgs.nixlore.dev>
References: <271923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271923#discussion_r1413462413
X-GitHub-Login: samuela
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

where did this set of directories come from? can we document the process? or better yet implement it programmatically?
