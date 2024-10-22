From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oil, oils-for-unix: 0.22.0 -> 0.23.0 and deprecate oil
Date: Tue, 22 Oct 2024 11:39:47 +0000
Message-ID: <350417.rc1810561567@nixpkgs.nixlore.dev>
In-Reply-To: <350417.rc1810151025@nixpkgs.nixlore.dev>
References: <350417@nixpkgs.nixlore.dev> <350417.rc1810151025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350417#discussion_r1810561567
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oi/oil/package.nix b/pkgs/by-name/oi/oil/package.nix
> @@ -5,13 +5,13 @@ let
>      name = "readline-all"; paths = [ readline readline.dev ];
>    };
>  in
> -stdenv.mkDerivation rec {
> +lib.trivial.warn "'oil' is deprecated in favor of the much faster C++ compiled binary 'oils-for-unix'. It will be removed soon. See also https://github.com/oils-for-unix/oils/wiki/Oils-Deployments" stdenv.mkDerivation rec {

Thanks a lot for the review & pointer!
Since both packages give the same output - except one is transpiled+compiled and one is only interpreted - I just deprecated `oil` now completely. It's also what upstream recommends.
