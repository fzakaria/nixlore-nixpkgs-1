From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: improve error reporting and assertions
Date: Thu, 20 Mar 2025 12:57:39 +0000
Message-ID: <390996.rc2005585452@nixpkgs.nixlore.dev>
In-Reply-To: <390996.patch.deff22bcc8ba@nixpkgs.nixlore.dev>
References: <390996@nixpkgs.nixlore.dev> <390996.patch.deff22bcc8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390996#discussion_r2005585452
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/errors.py b/nixos/lib/test-driver/src/test_driver/errors.py
> @@ -0,0 +1,19 @@
> [...]
> +
> +
> +class RequestedAssertionFailed(TestScriptError):
> +    """
> +    Subclass of `TestScriptError` that gets special treatment.
> +
> +    Exception raised when a requested assertion fails,
> +    e.g. `machine.succeed(...)` or `t.assertEqual(...)`.

```suggestion
    e.g. `machine.succeed(...)` or `t.assertEqual(...)`.

    This is separate from the base error class, to have a dedicated class name
    that better represents this kind of failures.
    (better readability in test output)
```
