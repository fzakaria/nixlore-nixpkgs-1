From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid top-level `with ...;` in `pkgs/development/lisp*`
Date: Thu, 28 Mar 2024 03:29:25 +0000
Message-ID: <299241.rc1542267003@nixpkgs.nixlore.dev>
In-Reply-To: <299241.patch.60ebb1a450f8@nixpkgs.nixlore.dev>
References: <299241@nixpkgs.nixlore.dev> <299241.patch.60ebb1a450f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299241#discussion_r1542267003
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules-new-obsolete/ql.nix b/pkgs/development/lisp-modules-new-obsolete/ql.nix
> @@ -1,99 +1,95 @@
> [...]
>      };
>      cl-cairo2-xlib = pkg: {
> -      nativeLibs = [ gtk2-x11 ];
> +      nativeLibs = [ pkgs.gtk2-x11 ];
>      };
>      cl-devil = pkg: {
>        nativeBuildInputs = [ pkgs.libdevil ];
>        nativeLibs = [ pkgs.libdevil ];

These lines are doing `pkgs.`
