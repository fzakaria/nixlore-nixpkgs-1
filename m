From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.13.0 -> 0.18.2
Date: Fri, 16 Aug 2024 06:25:23 +0000
Message-ID: <334854.rc1719399818@nixpkgs.nixlore.dev>
In-Reply-To: <334854.rc1718729208@nixpkgs.nixlore.dev>
References: <334854@nixpkgs.nixlore.dev> <334854.rc1718729208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334854#discussion_r1719399818
X-GitHub-Login: JasmineLowen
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

Thanks, TIL `cargoPatches` exist! I didn't know about that yet. Are there any better docs on the the rust utilities other than [this](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md) or grepping through nixpkgs?
