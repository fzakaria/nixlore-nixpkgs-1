From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: refactor nix logging functions
Date: Thu, 23 Jan 2025 04:02:55 +0000
Message-ID: <370742.rc1926329458@nixpkgs.nixlore.dev>
In-Reply-To: <370742.rc1925670041@nixpkgs.nixlore.dev>
References: <370742@nixpkgs.nixlore.dev> <370742.rc1925670041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370742#discussion_r1926329458
X-GitHub-Login: ConnorBaker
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

I had looked into using that previously, but correctly escaping JSON within Bash is very difficult. When I ignored that and tried to use simple text, I noticed it messed with the formatting of the output when `--print-build-logs` was passed to Nix. After that, I sort of shelved it. I'll add additional context to the PR description -- @emilazy had good ideas about how a better logging solution would function and I want to make a note of them, but it would require changes on the Nix side as well.
