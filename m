From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.paramiko: 3.4.0 -> 3.4.1
Date: Wed, 25 Sep 2024 12:31:25 +0000
Message-ID: <336708.rc1775140205@nixpkgs.nixlore.dev>
In-Reply-To: <336708.patch.d79538f2a8d9@nixpkgs.nixlore.dev>
References: <336708@nixpkgs.nixlore.dev> <336708.patch.d79538f2a8d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336708#discussion_r1775140205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paramiko/default.nix b/pkgs/development/python-modules/paramiko/default.nix
> @@ -32,19 +33,14 @@ buildPythonPackage rec {
> [...]
>  
> -  propagatedBuildInputs = [
> +  dependencies = [
>      bcrypt
>      cryptography
>      pyasn1
>      six
> -  ] ++ passthru.optional-dependencies.ed25519; # remove on 3.0 update

I haven't removed this line yet because I felt like it likely would cause several regressions and missing dependencies in other packages. Going to send some fixes to staging-next.
