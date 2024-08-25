From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rns: fix script shebang to use python-env
Date: Sun, 25 Aug 2024 19:54:38 +0000
Message-ID: <337285.rc1730420730@nixpkgs.nixlore.dev>
In-Reply-To: <337285.rc1730417128@nixpkgs.nixlore.dev>
References: <337285@nixpkgs.nixlore.dev> <337285.rc1730417128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337285#discussion_r1730420730
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rns/default.nix b/pkgs/development/python-modules/rns/default.nix
> @@ -34,6 +36,12 @@ buildPythonPackage rec {
>    # Module has no tests
>    doCheck = false;
>  
> +  patches = [
> +    (replaceVars ./fix-generated-shebang.patch {
> +      python = lib.getExe (python.withPackages (ps: [ ps.pyserial ]));

`python` designates exactly the one that matches your environment, I think, so these should be equivalent?
