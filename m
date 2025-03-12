From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromaprint: add checks
Date: Wed, 12 Mar 2025 17:13:51 +0000
Message-ID: <389190.rc1991949614@nixpkgs.nixlore.dev>
In-Reply-To: <389190.patch.099162f6b57f@nixpkgs.nixlore.dev>
References: <389190@nixpkgs.nixlore.dev> <389190.patch.099162f6b57f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389190#discussion_r1991949614
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chromaprint/package.nix b/pkgs/by-name/ch/chromaprint/package.nix
> @@ -76,8 +77,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +      # sha256 because actual output of fpcalc is quite long
> +      expectedHash = "81d848a94e5f0ddbe7ef0f45caab21269ef082cf8aab9ce3f0d1f1e026c1ce62";
> +    in
> +    ''
> +      runHook preCheck
> +      tests/all_tests
> +      diff -u <(src/cmd/fpcalc ${exampleAudio} | sha256sum | cut -c-64) <(echo "${expectedHash}")

This line relies on `withTools` being true.
