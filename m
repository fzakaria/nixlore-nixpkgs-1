From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: refactor nix logging functions
Date: Thu, 23 Jan 2025 04:04:44 +0000
Message-ID: <370742.rc1926330313@nixpkgs.nixlore.dev>
In-Reply-To: <370742.rc1925670041@nixpkgs.nixlore.dev>
References: <370742@nixpkgs.nixlore.dev> <370742.rc1925670041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370742#discussion_r1926330313
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -56,60 +56,100 @@ getAllOutputNames() {
> [...]
> +  # NOTE: Our index into FUNCNAME is 2, not 1, because we are only ever to be called from the nix*Log family of
> +  # functions, never directly.
> +  local callerName="${FUNCNAME[2]}"
> +  if [[ $callerName == "_callImplicitHook" ]]; then
> +    callerName="${hookName:?}"
> +  fi
> +
> +  # Use the function name of the caller's caller, since we should only every be invoked by nix*Log functions.

I definitely agree with all of that. It's bleeding edge at the moment, no doubt.
