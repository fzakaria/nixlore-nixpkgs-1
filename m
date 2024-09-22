From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncmpcpp: 0.9.2 -> 0.10
Date: Sun, 22 Sep 2024 17:15:18 +0000
Message-ID: <343282.rc1770597008@nixpkgs.nixlore.dev>
In-Reply-To: <343282.patch.b0b4b0e15f15@nixpkgs.nixlore.dev>
References: <343282@nixpkgs.nixlore.dev> <343282.patch.b0b4b0e15f15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343282#discussion_r1770597008
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ncmpcpp/default.nix b/pkgs/applications/audio/ncmpcpp/default.nix
> @@ -1,53 +1,88 @@
> [...]
> +    ''
> +    + lib.optionalString stdenv.isDarwin ''
> +      # std::result_of was removed in c++20 and unusable for clang16
> +      substituteInPlace ./configure \
> +        --replace-fail "std=c++20" "std=c++17"
> +    '';
> +
>    meta = with lib; {

Since you are already rewriting most of `meta`, I think it is a good practice to avoid `with lib`, and rather do `lib.maintainers` and  `lib.platforms`. Discussed in e.g. https://github.com/NixOS/nixpkgs/issues/208242
