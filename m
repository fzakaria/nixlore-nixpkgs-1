From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: add interpreter support
Date: Fri, 27 Jun 2025 09:40:22 +0000
Message-ID: <380842.rc2171419964@nixpkgs.nixlore.dev>
In-Reply-To: <380842.patch.02790366caaf@nixpkgs.nixlore.dev>
References: <380842@nixpkgs.nixlore.dev> <380842.patch.02790366caaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380842#discussion_r2171419964
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -194,13 +197,16 @@ let
>            zlib
>            libxml2
>            openssl
> +          pcre2
> +          libffi

Adding libffi seems to cause issues on `aarch64-darwin`. For `buildInputs`, consider using `lib.optionals` to conditionally include libffi when `with*` inputs are present.

https://github.com/NixOS/nixpkgs/blob/10fa426b3db03a22e7c9f79c97fbcff9b72cbb59/pkgs/development/libraries/libffi/3.3.nix#L73-L74
