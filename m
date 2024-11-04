From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: proper syntax for Windows patches
Date: Mon, 04 Nov 2024 08:44:15 +0000
Message-ID: <351010.rc1827375925@nixpkgs.nixlore.dev>
In-Reply-To: <351010.patch.708a493c1397@nixpkgs.nixlore.dev>
References: <351010@nixpkgs.nixlore.dev> <351010.patch.708a493c1397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351010#discussion_r1827375925
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -310,12 +310,28 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
> [...]
>      };
> -  in [
> -    "${mingw-patch}/*.patch"
> -  ]);
> +  in (
> +    builtins.map (f: "${mingw-patch}/${f}")
> +    [
> +      # The other patches in that repo are already applied to 3.11.10

This comment says 3.11.10, the other comment above says "# for python 3.11.9 at the time of writing." - is this mismatch on purpose?
