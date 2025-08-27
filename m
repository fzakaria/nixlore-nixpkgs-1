From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stix2-patterns: fix dependency on incorrect version of antlr4
Date: Wed, 27 Aug 2025 20:16:47 +0000
Message-ID: <352109.rc2305209015@nixpkgs.nixlore.dev>
In-Reply-To: <352109.patch.454faa381584@nixpkgs.nixlore.dev>
References: <352109@nixpkgs.nixlore.dev> <352109.patch.454faa381584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352109#discussion_r2305209015
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stix2-patterns/default.nix b/pkgs/development/python-modules/stix2-patterns/default.nix
> @@ -23,30 +24,17 @@ buildPythonPackage rec {
> [...]
> -      --replace-fail "antlr4-python3-runtime~=" "antlr4-python3-runtime>="
> -  '';
> -
>    build-system = [ setuptools ];
>  
>    dependencies = [
> -    antlr4-python3-runtime
> +    (antlr4-python3-runtime.override { antlr4 = antlr4_9; })

Overriding Python dependencies is not allowed within `python3Packages`.
