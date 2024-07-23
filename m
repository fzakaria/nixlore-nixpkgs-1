From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Tue, 23 Jul 2024 21:41:44 +0000
Message-ID: <329403.rc1688760653@nixpkgs.nixlore.dev>
In-Reply-To: <329403.patch.e89304a6e803@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.patch.e89304a6e803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1688760653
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

Your tests don't run at all during the build.
You need to add `pytestCheckHook` to `nativeCheckInputs` (in other packages also):

```suggestion
  nativeCheckInputs = [
    ...
    pytestCheckHook
    ...
  ];
```

After that, restart your build.
