From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Wed, 22 Jan 2025 13:41:34 +0000
Message-ID: <370750.rc1925342924@nixpkgs.nixlore.dev>
In-Reply-To: <370750.patch.34539b291caa@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev> <370750.patch.34539b291caa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#discussion_r1925342924
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
> @@ -0,0 +1,93 @@
> [...]
> +        exit 1
> +      fi
> +    fi
> +
> +    if [[ $path == "$symlinkTarget" ]]; then
> +      # symlinkTarget is reflexive
> +      errorMessage="the symlink $path is reflexive $symlinkTarget"
> +      if [[ -z ${allowReflexiveSymlinks-} ]]; then

I'm not sold on the usecase for these smaller escape hatches (`allowReflexiveSymlinks` and `allowDanglingSymlinks`). Seems to me that `dontCheckForBrokenSymlinks` is the right tool for the unknown but theorized to be small use of broken symlinks.
