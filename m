From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.13.0 -> 0.18.2
Date: Thu, 15 Aug 2024 17:11:12 +0000
Message-ID: <334854.rc1718729208@nixpkgs.nixlore.dev>
In-Reply-To: <334854.patch.ffa38763a06d@nixpkgs.nixlore.dev>
References: <334854@nixpkgs.nixlore.dev> <334854.patch.ffa38763a06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334854#discussion_r1718729208
X-GitHub-Login: alyssais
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

Upstream provides a Cargo.lock, so we don't need to put it in Nixpkgs — we can use `cargoHash` and just put a small patch updating time in `cargoPatches`.
