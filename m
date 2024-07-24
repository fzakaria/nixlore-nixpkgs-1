From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Wed, 24 Jul 2024 19:29:55 +0000
Message-ID: <329403.rc1690324569@nixpkgs.nixlore.dev>
In-Reply-To: <329403.patch.e89304a6e803@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.patch.e89304a6e803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1690324569
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    more-itertools
> +  ];
> +
> +  preCheck = ''
> +    export HOME=$TMPDIR
> +  '';
> +
> +  nativeCheckInputs = [

Yes, but the dosen't work this way. You need to add `pytestCheckHook`. I've run your code locally and it doesn't run tests. You can run it with and without it and see the difference.

https://nixos.org/manual/nixpkgs/unstable/#contributing-guidelines
> Make sure the tests are enabled using for example [pytestCheckHook](https://nixos.org/manual/nixpkgs/unstable/#using-pytestcheckhook) and, in the case of libraries, are passing for all interpreters. If certain tests fail they can be disabled individually. Try to avoid disabling the tests altogether. In any case, when you disable tests, leave a comment explaining why.
