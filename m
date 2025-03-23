From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.unity-test-parser: init at 0.1.1
Date: Sun, 23 Mar 2025 21:21:01 +0000
Message-ID: <392487.rc2009259983@nixpkgs.nixlore.dev>
In-Reply-To: <392487.patch.6d9dabcebb11@nixpkgs.nixlore.dev>
References: <392487@nixpkgs.nixlore.dev> <392487.patch.6d9dabcebb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392487#discussion_r2009259983
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unity-test-parser/default.nix b/pkgs/development/python-modules/unity-test-parser/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    approvaltests
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlagsArray = [
> +    "--deselect=tests/test_junit.py::TestJUnitOutput::test_junit_from_unity_fixture"
> +    "--deselect=tests/test_junit.py::TestJUnitOutput::test_junit_from_unity_normal"
> +  ];

```suggestion
  disabledTests = [
    # A comment why the tests are failing to help the next person...
    "test_junit_from_unity_fixture"
    "test_junit_from_unity_normal"
  ];
```
