From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Tue, 09 Jul 2024 02:11:33 +0000
Message-ID: <307880.rc1669547235@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667585439@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667585439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1669547235
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctools/meson.build b/pkgs/by-name/cc/cctools/meson.build
> @@ -0,0 +1,606 @@
> [...]
> +    sources : ['misc/strip.c']
> +)
> +install_man('man/nmedit.1')
> +
> +otool = executable(
> +    f'@target_prefix@otool',
> +    c_args : ['-DEFI_SUPPORT'],
> +    dependencies : [libcxx],

At one point there were C++-related link errors, but it doesn’t appear to be happening anymore. I’ll drop it.
