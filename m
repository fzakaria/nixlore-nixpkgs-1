From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: improve error reporting and assertions
Date: Tue, 18 Mar 2025 20:25:51 +0000
Message-ID: <390996.rc2001940647@nixpkgs.nixlore.dev>
In-Reply-To: <390996.rc2001526778@nixpkgs.nixlore.dev>
References: <390996@nixpkgs.nixlore.dev> <390996.rc2001526778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390996#discussion_r2001940647
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/errors.py b/nixos/lib/test-driver/src/test_driver/errors.py
> @@ -0,0 +1,16 @@
> [...]
> +    between other log-lines.
> +    """
> +
> +
> +class NixOSRequestedAssertionFailed(TestScriptError):
> +    """
> +    Exception raised when a requested assertion,
> +    e.g. `machine.succeed()` or `t.assertEqual()`, fails.

The idea for the difference is to separate an assertion that you (the user) explicitly requested to check in the test script (where you have an explicit error type before the whole message), vs a transitive error in the test driver for some reason that you didn't necessarily expect to happen 🤔
