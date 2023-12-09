From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Backport 271078 to staging 23.11
Date: Sat, 09 Dec 2023 00:28:30 +0000
Message-ID: <273040.rc1421145657@nixpkgs.nixlore.dev>
In-Reply-To: <273040.patch.545055a600dc@nixpkgs.nixlore.dev>
References: <273040@nixpkgs.nixlore.dev> <273040.patch.545055a600dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273040#discussion_r1421145657
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/hooks/mark-for-cudatoolkit-root-hook.sh b/pkgs/development/compilers/cudatoolkit/hooks/mark-for-cudatoolkit-root-hook.sh
> @@ -1,8 +1,14 @@
>  # shellcheck shell=bash
> 
> +# Should we mimick cc-wrapper's "hygiene"?
> +[[ -z ${strictDeps-} ]] || (( "$hostOffset" < 0 )) || return 0

I shouldn't backport this bit though
