From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python313Packages.dnspython: don't run tests that connect to internet
Date: Sat, 21 Dec 2024 16:41:15 +0000
Message-ID: <367142.rc1894655671@nixpkgs.nixlore.dev>
In-Reply-To: <367142.rc1894653710@nixpkgs.nixlore.dev>
References: <367142@nixpkgs.nixlore.dev> <367142.rc1894653710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367142#discussion_r1894655671
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
> @@ -55,6 +56,11 @@ buildPythonPackage rec {
>  
>    checkInputs = [ cacert ] ++ optional-dependencies.DNSSEC;
>  
> +  # don't run live tests
> +  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +    NO_INTERNET = 1;

ok. has condition again.
