From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Thu, 18 Apr 2024 21:08:28 +0000
Message-ID: <301416.rc1571386282@nixpkgs.nixlore.dev>
In-Reply-To: <301416.patch.9230c2cc8d9b@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.patch.9230c2cc8d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1571386282
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook.sh b/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook.sh
> @@ -1,14 +1,25 @@
>  # shellcheck shell=bash
> 
> -# Should we mimick cc-wrapper's "hygiene"?
> -[[ -z ${strictDeps-} ]] || (( "$hostOffset" < 0 )) || return 0
> +(( ${hostOffset:?} == -1 && ${targetOffset:?} == 0)) || return 0

Side note: I believe that "in practice" the derivation never sees offsets other than `{-1, 0, 1}`, but I saw other hooks write `< 0` instead of `== -1`... I really can't say what this change means in the larger scheme of things
