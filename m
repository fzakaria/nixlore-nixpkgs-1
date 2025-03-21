From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: improve error reporting and assertions
Date: Fri, 21 Mar 2025 13:35:34 +0000
Message-ID: <390996.rc2007594413@nixpkgs.nixlore.dev>
In-Reply-To: <390996.patch.deff22bcc8ba@nixpkgs.nixlore.dev>
References: <390996@nixpkgs.nixlore.dev> <390996.patch.deff22bcc8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390996#discussion_r2007594413
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/errors.py b/nixos/lib/test-driver/src/test_driver/errors.py
> @@ -0,0 +1,20 @@
> [...]
> +class RequestedAssertionFailed(AssertionError):
> +    """
> +    Special assertion that gets thrown on an assertion error,
> +    e.g. a failing `t.assertEqual(...)` or `machine.succeed(...)`.
> +
> +    This gets special treatment in error reporting: i.e. it gets
> +    `!!!` as prefix just as `MachineError`, but all stack frames that are
> +    not from `testScript` also get removed.

Or what about removing the negative? As in:
```suggestion
    `!!!` as prefix just as `MachineError`, but only stack frames coming
    from `testScript` will show up in logs.
```
