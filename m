From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-fast-build: init at 1.0.0
Date: Mon, 01 Jul 2024 21:56:58 +0000
Message-ID: <313554.rc1661579439@nixpkgs.nixlore.dev>
In-Reply-To: <313554.patch.71f2e6b8b030@nixpkgs.nixlore.dev>
References: <313554@nixpkgs.nixlore.dev> <313554.patch.71f2e6b8b030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313554#discussion_r1661579439
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-fast-build/package.nix b/pkgs/by-name/ni/nix-fast-build/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  disabledTests = [
> +    # fail due to using nix
> +    "test_build"
> +    "test_eval_error"
> +    "test_remote"
> +  ];
> +
> +  pythonImportsCheck = [ "nix_fast_build" ];

This basically checks the same thing as the only test left in pytest. Maybe an

```
checkPhase = ''
  PYTHONPATH= $out/bin/nix-fast-build --help
'';
```

could be added for a smoke test?
