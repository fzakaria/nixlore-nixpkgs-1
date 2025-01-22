From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Wed, 22 Jan 2025 19:16:23 +0000
Message-ID: <370750.rc1925842083@nixpkgs.nixlore.dev>
In-Reply-To: <370750.rc1925320735@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev> <370750.rc1925320735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#discussion_r1925842083
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
> @@ -0,0 +1,93 @@
> [...]
> +  local path
> +  local pathParent
> +  local symlinkTarget
> +  local errorMessage
> +  local -i numDanglingSymlinks=0
> +  local -i numReflexiveSymlinks=0
> +
> +  # TODO(@connorbaker): This hook doesn't check for cycles in symlinks.

I added a note to the docs in 51b2764e9fcd4ef768de7590ce796d619ef82cd2 to mention that the hook doesn't deal with cycles.
