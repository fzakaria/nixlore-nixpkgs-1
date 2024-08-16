From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.13.0 -> 0.18.2
Date: Fri, 16 Aug 2024 16:05:01 +0000
Message-ID: <334854.rc1720038280@nixpkgs.nixlore.dev>
In-Reply-To: <334854.rc1718729208@nixpkgs.nixlore.dev>
References: <334854@nixpkgs.nixlore.dev> <334854.rc1718729208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334854#discussion_r1720038280
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -22,28 +22,32 @@
> [...]
>    };
> -  patches = [
> -    # Disables a doctest that depends on a nightly feature
> -    ./0001-re_space_view_time_series-utils-patch-out-doctests-w.patch
>  
> +  # patch https://github.com/NixOS/nixpkgs/issues/332957
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock

@RobWalt you beat me to it! Thanks!

I noticed the patch generated from the master branch isn't applicable to the release commit, so I wanted to look into whether it's possible to pass a `postPatch` to the FOD and use some kind of a TOML editor to reset the versions unconditionally so that the "patch" would be more generally applicable. I'm unhappy about override-ability of this kind of packages...
