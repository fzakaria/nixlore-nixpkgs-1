From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidpython2: init at 2.1.0
Date: Mon, 24 Jun 2024 15:46:00 +0000
Message-ID: <305753.rc1651255860@nixpkgs.nixlore.dev>
In-Reply-To: <305753.patch.9d942c5b6c92@nixpkgs.nixlore.dev>
References: <305753@nixpkgs.nixlore.dev> <305753.patch.9d942c5b6c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305753#discussion_r1651255860
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solidpython2/default.nix b/pkgs/development/python-modules/solidpython2/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  dependencies = [
> +    ply
> +    setuptools
> +  ];
> +  pythonImportsCheck = [ "solid2" ];
> +  checkPhase = ''
> +    python $TMPDIR/source/tests/run_tests.py
> +  '';

```suggestion
  checkPhase = ''
    runHook preCheck

    python $TMPDIR/source/tests/run_tests.py

    runHook postCheck
  '';
```
