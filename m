From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdc: 11.4.0 -> 13.2.0, bootstrap from gdc11
Date: Thu, 09 Nov 2023 06:17:06 +0000
Message-ID: <261947.rc1387532813@nixpkgs.nixlore.dev>
In-Reply-To: <261947.patch.611360ca6ccb@nixpkgs.nixlore.dev>
References: <261947@nixpkgs.nixlore.dev> <261947.patch.611360ca6ccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261947#discussion_r1387532813
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/gcc-13-libphobos.patch b/pkgs/development/compilers/gcc/patches/gcc-13-libphobos.patch
> @@ -0,0 +1,130 @@
> [...]
> ++EXTRA_TARGET_FLAGS_D = \
> ++	"`echo $(EXTRA_TARGET_FLAGS) | sed -e 's/-idirafter [^ ]*//g'`"
> + 
> + TARGET_FLAGS_TO_PASS = $(BASE_FLAGS_TO_PASS) $(EXTRA_TARGET_FLAGS)
> ++TARGET_FLAGS_TO_PASS_D = $(BASE_FLAGS_TO_PASS) $(EXTRA_TARGET_FLAGS_D)
> + 
> + # Flags to pass down to gcc.  gcc builds a library, libgcc.a, so it
> + # unfortunately needs the native compiler and the target ar and

Can't we do this without patching Makefiles?  It looks like it's just influencing environment variables.  Surely that can be accomplished without patching...

This patch is likely going to have to be regenerated on every version bump.  Unlike source code, gcc's Makefiles and configury tend to change frequently.
