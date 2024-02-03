From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mesa: reword expression
Date: Sat, 03 Feb 2024 16:45:33 +0000
Message-ID: <286071.rc1477096599@nixpkgs.nixlore.dev>
In-Reply-To: <286071.patch.ffe2d2fe9db0@nixpkgs.nixlore.dev>
References: <286071@nixpkgs.nixlore.dev> <286071.patch.ffe2d2fe9db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286071#discussion_r1477096599
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -168,61 +194,62 @@ self = stdenv.mkDerivation {
> [...]
>      # meson auto_features enables these features, but we do not want them
> -    "-Dandroid-libbacktrace=disabled"
> +    (lib.mesonEnable "android-libbacktrace" false)
>  
> -  ] ++ lib.optionals stdenv.isLinux [
> -    "-Dglvnd=true"
> +    (lib.mesonEnable "libunwind" (!withLibunwind))
> +    (lib.mesonEnable "valgrind" (!withValgrind))

Looks like reversed logic here.
