From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dnspython: revert duplicate NO_INTERNET=1
Date: Sat, 21 Dec 2024 20:49:45 +0000
Message-ID: <367208.rc1894686149@nixpkgs.nixlore.dev>
In-Reply-To: <367208.patch.e03546c4a1e5@nixpkgs.nixlore.dev>
References: <367208@nixpkgs.nixlore.dev> <367208.patch.e03546c4a1e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367208#discussion_r1894686149
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
> @@ -56,10 +55,8 @@ buildPythonPackage rec {
> [...]
>    checkInputs = [ cacert ] ++ optional-dependencies.DNSSEC;
>  
> -  # don't run live tests
> -  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> -    NO_INTERNET = 1;
> -  };
> +  # don't run tests that depend on the internet
> +  env.NO_INTERNET = 1;

Looks like that the `preCheck` section can be removed.
