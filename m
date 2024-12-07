From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix cross eval issues
Date: Sat, 07 Dec 2024 16:42:53 +0000
Message-ID: <362546.rc1874531156@nixpkgs.nixlore.dev>
In-Reply-To: <362546.rc1874530662@nixpkgs.nixlore.dev>
References: <362546@nixpkgs.nixlore.dev> <362546.rc1874530662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362546#discussion_r1874531156
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -204,7 +204,7 @@ let
>    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
>      "--disable-toolbox-glue"
>    ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> -    "PYTHON_FOR_BUILD=${lib.getBin buildPackages.python}/bin/python"
> +    "PYTHON_FOR_BUILD=${lib.getBin buildPackages.python2}/bin/python"

Strangely, `buildPackages.python27` doesn't have `meta.mainProgram` set, so `lib.getExe buildPackages.python27` doesn't work.
