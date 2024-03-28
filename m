From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid top-level `with ...;` in `pkgs/development/lisp*`
Date: Thu, 28 Mar 2024 01:48:26 +0000
Message-ID: <299241.rc1542215522@nixpkgs.nixlore.dev>
In-Reply-To: <299241.patch.60ebb1a450f8@nixpkgs.nixlore.dev>
References: <299241@nixpkgs.nixlore.dev> <299241.patch.60ebb1a450f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299241#discussion_r1542215522
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules-new-obsolete/ql.nix b/pkgs/development/lisp-modules-new-obsolete/ql.nix
> @@ -1,99 +1,95 @@
> [...]
>    # FIXME: automatically add nativeLibs based on conditions signalled
>  
>    # Try to keep this list sorted
>    extras = {
>      cffi-libffi = pkg: {
> -      nativeBuildInputs = [ libffi ];
> -      nativeLibs = [ libffi ];
> +      nativeBuildInputs = [ pkgs.libffi ];

Hm, I'd have done `extras = with pkgs; {` instead. Not sure this is worth the diff, as it's also adding noise now.
