From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Wed, 22 Jan 2025 13:43:09 +0000
Message-ID: <370750.rc1925345288@nixpkgs.nixlore.dev>
In-Reply-To: <370750.patch.34539b291caa@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev> <370750.patch.34539b291caa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#discussion_r1925345288
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
> @@ -0,0 +1,93 @@
> [...]
> +        numDanglingSymlinks+=1
> +      else
> +        nixInfoLog "$errorMessage"
> +      fi
> +
> +    else
> +      # symlinkTarget exists and is irreflexive
> +      nixInfoLog "the symlink $path is irreflexive and points to a target which exists"

I'd skip this log or put it at `nixDebugLog`. It's super chatty.
