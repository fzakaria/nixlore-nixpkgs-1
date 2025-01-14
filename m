From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.levenshtein: 0.26.0 -> 0.27.0
Date: Tue, 14 Jan 2025 08:35:42 +0000
Message-ID: <373668.rc1914433528@nixpkgs.nixlore.dev>
In-Reply-To: <373668.patch.c0954a8d2f38@nixpkgs.nixlore.dev>
References: <373668@nixpkgs.nixlore.dev> <373668.patch.c0954a8d2f38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373668#discussion_r1914433528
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

FWIW: this is a clang-19 / libcxx-19 error and not specific to darwin

https://releases.llvm.org/19.1.0/projects/libcxx/docs/ReleaseNotes.html#deprecations-and-removals
> The base template for std::char_traits has been removed in LLVM 19. If you are using std::char_traits with types other than char, wchar_t, char8_t, char16_t, char32_t or a custom character type for which you specialized std::char_traits, your code will stop working. The Standard does not mandate that a base template is provided, and such a base template is bound to be incorrect for some types, which could currently cause unexpected behavior while going undetected

and should be reported upstream as I think g++ will be following at some point
