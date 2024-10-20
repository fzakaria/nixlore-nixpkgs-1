From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alioth: init at 0.5.0
Date: Sun, 20 Oct 2024 20:51:03 +0000
Message-ID: <339782.rc1807940662@nixpkgs.nixlore.dev>
In-Reply-To: <339782.rc1745918261@nixpkgs.nixlore.dev>
References: <339782@nixpkgs.nixlore.dev> <339782.rc1745918261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339782#discussion_r1807940662
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alioth/package.nix b/pkgs/by-name/al/alioth/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  cargoHash = "sha256-J+1SXHQJJxT0qN/ELAvwQFnKCo13ZrQClpbfleM4PkA=";
> +
> +  separateDebugInfo = true;
> +
> +  checkFlags = [
> +    # Failing test case
> +    "--skip" "test_align_up_panic"

The tests use `debug_assert_eq!` but in nixpkgs the checks run with the release build. I've put in a proper fix.
