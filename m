From: "toyboot4e" <toyboot4e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] online-judge-verify-helper: init at 5.6.0
Date: Fri, 27 Jun 2025 17:51:18 +0000
Message-ID: <420544.rc2172558202@nixpkgs.nixlore.dev>
In-Reply-To: <420544.patch.4e0a5c2b25f1@nixpkgs.nixlore.dev>
References: <420544@nixpkgs.nixlore.dev> <420544.patch.4e0a5c2b25f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420544#discussion_r2172558202
X-GitHub-Login: toyboot4e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/online-judge-verify-helper/default.nix b/pkgs/development/python-modules/online-judge-verify-helper/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    "tests/test_python"
> +    "tests/test_rust"
> +    "tests/test_stats"
> +    "tests/test_verify"
> +  ];
> +
> +  # No version check command, just ensure they run
> +  checkPhase = ''

Do you mean this? Thanks for the review!

```py
  checkPhase = ''
    runHook preCheck
    export PATH=$out/bin:$PATH
    oj-verify --help > /dev/null
    oj-bundle --help > /dev/null
    runHook postCheck
  '';
```
