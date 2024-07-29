From: "erooke" <erooke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytask: init at 0.5.1
Date: Mon, 29 Jul 2024 15:53:26 +0000
Message-ID: <321304.rc1695473008@nixpkgs.nixlore.dev>
In-Reply-To: <321304.rc1694344151@nixpkgs.nixlore.dev>
References: <321304@nixpkgs.nixlore.dev> <321304.rc1694344151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321304#discussion_r1695473008
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytask/default.nix b/pkgs/development/python-modules/pytask/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    git
> +    deepdiff
> +    nbmake
> +    pexpect
> +    pytest-cov

Turns out this was not needed at all to build the tests. There are some other test dependencies which upstream declares in pyproject.toml but are not used (deepdiff for example) should those be removed also?
