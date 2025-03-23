From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.unity-test-parser: init at 0.1.1
Date: Sun, 23 Mar 2025 21:20:02 +0000
Message-ID: <392487.rc2009259775@nixpkgs.nixlore.dev>
In-Reply-To: <392487.patch.6d9dabcebb11@nixpkgs.nixlore.dev>
References: <392487@nixpkgs.nixlore.dev> <392487.patch.6d9dabcebb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392487#discussion_r2009259775
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unity-test-parser/default.nix b/pkgs/development/python-modules/unity-test-parser/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  nativeCheckInputs = [
> +    approvaltests
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlagsArray = [
> +    "--deselect=tests/test_junit.py::TestJUnitOutput::test_junit_from_unity_fixture"
> +    "--deselect=tests/test_junit.py::TestJUnitOutput::test_junit_from_unity_normal"

use `disabledTests` and add a comment with the reason for disabling them
