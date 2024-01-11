From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: add java bindings
Date: Thu, 11 Jan 2024 13:34:30 +0000
Message-ID: <280279.rc1448874856@nixpkgs.nixlore.dev>
In-Reply-To: <280279.patch.e130791ad6e1@nixpkgs.nixlore.dev>
References: <280279@nixpkgs.nixlore.dev> <280279.patch.e130791ad6e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280279#discussion_r1448874856
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -192,6 +196,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postInstall = ''
>      wrapPythonPrograms
> +
> +    (cd $out/lib ; ln -s ./jni/libgdalalljni.so)

Adding the symlink allows to use the usual referencing mechanisms (like `lib.makeLibraryPath`).
