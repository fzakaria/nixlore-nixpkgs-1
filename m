From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pypass: Remove nose dependency; modernize
Date: Fri, 26 Jul 2024 18:00:39 +0000
Message-ID: <330222.rc1693427885@nixpkgs.nixlore.dev>
In-Reply-To: <330222.patch.38ba83534f09@nixpkgs.nixlore.dev>
References: <330222@nixpkgs.nixlore.dev> <330222.patch.38ba83534f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330222#discussion_r1693427885
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypass/default.nix b/pkgs/development/python-modules/pypass/default.nix
> @@ -47,42 +47,39 @@ buildPythonPackage rec {
> [...]
> -  checkPhase = ''
> -    runHook preCheck
> -    HOME=$TEMP GNUPGHOME=pypass/tests/gnupg nosetests -v --exclude=test_show_clip .
> -    runHook postCheck
> -  '';
> +  # Presumably this test needs the X clipboard, which we don't have
> +  # as the test environment is non-graphical.
> +  disabledTests = [ "test_show_clip" ];

`xvfb-run` could come in handy here, but it’s not a big deal.
