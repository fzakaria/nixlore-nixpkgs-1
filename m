From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.amaranth: 0.4.5 -> 0.5.0
Date: Sun, 30 Jun 2024 15:43:26 +0000
Message-ID: <322278.rc1660204621@nixpkgs.nixlore.dev>
In-Reply-To: <322278.patch.7bb193f85efd@nixpkgs.nixlore.dev>
References: <322278@nixpkgs.nixlore.dev> <322278.patch.7bb193f85efd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322278#discussion_r1660204621
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jschon/default.nix b/pkgs/development/python-modules/jschon/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    pytestCheckHook
> +    hypothesis
> +    requests
> +    pytest-httpserver
> +    #pytest-benchmark # not needed for distribution
> +    pytest-xdist # not used upstream, but massive speedup
> +  ];
> +

```suggestion
  # remote schema tests need loopback networking access
  __darwinAllowLocalNetworking = true;
```

Alternately, just disabling the problematic tests:
```
  disabledTests = [
    "test_json_loadr"
    "test_remote_source"
  ];
```
