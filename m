From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.term-image: init at 0.7.2
Date: Sat, 12 Oct 2024 07:14:35 +0000
Message-ID: <347924.rc1797621647@nixpkgs.nixlore.dev>
In-Reply-To: <347924.patch.9675082459ed@nixpkgs.nixlore.dev>
References: <347924@nixpkgs.nixlore.dev> <347924.patch.9675082459ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347924#discussion_r1797621647
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/term-image/default.nix b/pkgs/development/python-modules/term-image/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ] ++ optional-dependencies.urwid;
> +
> +  # test_url needs online access
> +  pytestFlagsArray = [ "--ignore=tests/test_image/test_url.py" ];

```suggestion
  disabledTestPaths = [
    # test_url needs online access
    "tests/test_image/test_url.py"
  ];
```
