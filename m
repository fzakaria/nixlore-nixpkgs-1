From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] charmcraft: init at 2.6.0
Date: Fri, 12 Apr 2024 09:09:29 +0000
Message-ID: <303369.rc1562275359@nixpkgs.nixlore.dev>
In-Reply-To: <303369.patch.f6e8d5fa8755@nixpkgs.nixlore.dev>
References: <303369@nixpkgs.nixlore.dev> <303369.patch.f6e8d5fa8755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303369#discussion_r1562275359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/charmcraft/package.nix b/pkgs/by-name/ch/charmcraft/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +      pyfakefs
> +      pytest-check
> +      pytest-mock
> +      pytest-subprocess
> +      pytestCheckHook
> +      responses
> +    ]
> +    ++ [ git ];

```suggestion
  nativeCheckInputs = with python3Packages; [
    pyfakefs
    pytest-check
    pytest-mock
    pytest-subprocess
    pytestCheckHook
    responses
  ] ++ [ git ];
```
we don't want to verify the code quality, as it only creates chores for us and doesn't really prove anything
