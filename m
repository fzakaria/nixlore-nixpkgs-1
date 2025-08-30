From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.loro: init at 1.5.4
Date: Sat, 30 Aug 2025 02:08:15 +0000
Message-ID: <405160.rc2311737659@nixpkgs.nixlore.dev>
In-Reply-To: <405160.patch.81cdc8766c51@nixpkgs.nixlore.dev>
References: <405160@nixpkgs.nixlore.dev> <405160.patch.81cdc8766c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405160#discussion_r2311737659
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/loro/default.nix b/pkgs/development/python-modules/loro/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlagsArray = [
> +    "-k 'not test_version'"
> +  ];

```suggestion
  disabledTests = [
    # (explain why we disable this test)
    "test_version'"
  ];
```
