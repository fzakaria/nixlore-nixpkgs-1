From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Tue, 09 Jul 2024 02:15:52 +0000
Message-ID: <307880.rc1669549511@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667577121@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667577121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1669549511
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctools/meson.build b/pkgs/by-name/cc/cctools/meson.build
> @@ -0,0 +1,606 @@
> [...]
> +
> +
> +incdirs = include_directories('include')
> +
> +# Static libraries
> +libstuff = static_library(
> +    'stuff',
> +    c_args : [

The Meson equivalent would be setting `cpp_std`, but that has to be done at the project level. It’s possible to set the language standard at the subproject level, but that would require splitting up the file and make maintenance more messy. (I’d only do that if I actually forked the repo and maintained the patches outside of nixpkgs, but I don’t want to do that.)
