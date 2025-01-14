From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.levenshtein: 0.26.0 -> 0.27.0
Date: Tue, 14 Jan 2025 10:05:39 +0000
Message-ID: <373668.rc1914557582@nixpkgs.nixlore.dev>
In-Reply-To: <373668.rc1914433528@nixpkgs.nixlore.dev>
References: <373668@nixpkgs.nixlore.dev> <373668.rc1914433528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373668#discussion_r1914557582
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/levenshtein/default.nix b/pkgs/development/python-modules/levenshtein/default.nix
> @@ -44,11 +42,15 @@ buildPythonPackage rec {
> [...]
> -    changelog = "https://github.com/maxbachmann/Levenshtein/blob/${src.rev}/HISTORY.md";
> -    license = licenses.gpl2Plus;
> -    maintainers = with maintainers; [ fab ];
> +    changelog = "https://github.com/maxbachmann/Levenshtein/blob/v${version}/HISTORY.md";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ fab ];
> +    badPlatforms = [
> +      # error: implicit instantiation of undefined template 'std::char_traits<unsigned int>'

> This is what I thought, but I'm not very familiar with C/++ compiler errors. I tried to add `-Wno-error` to `NIX_CFLAGS_COMPILE` but this time it was not enough.

unfortunately these `char_traits` errors can't be resolved with a compiler flag. sometimes can just substitute the correct type -- would be a `char32_t` in this case which is basically an `uint32_t` / `unsigned int`. many times we've seen the error it ends up being in a test so we just report the error and disable the test. though in this case `cython` doesn't seem to recognize `char32_t` so a little more effort is involved.
