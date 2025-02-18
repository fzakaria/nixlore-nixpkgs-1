From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Tue, 18 Feb 2025 22:18:22 +0000
Message-ID: <371541.rc1960671085@nixpkgs.nixlore.dev>
In-Reply-To: <371541.patch.b236f1fbb60c@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.patch.b236f1fbb60c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1960671085
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fava/package.nix b/pkgs/by-name/fa/fava/package.nix
> @@ -39,17 +41,20 @@ python3Packages.buildPythonApplication rec {
> [...]
>    nativeCheckInputs = [ python3Packages.pytestCheckHook ];
>  
> -  preCheck = ''
> -    export HOME=$TEMPDIR
> -  '';
> +  env = {
> +    # Needed for tests
> +    HOME = "$(mktemp -d)";

This should stay in preCheck
