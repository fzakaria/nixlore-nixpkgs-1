From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: Refactor test suite
Date: Sun, 16 Feb 2025 17:13:49 +0000
Message-ID: <378705.rc1957372328@nixpkgs.nixlore.dev>
In-Reply-To: <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
References: <378705@nixpkgs.nixlore.dev> <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378705#discussion_r1957372328
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/python-utils.py b/nixos/tests/acme/python-utils.py
> @@ -0,0 +1,166 @@
> [...]
> +    )
> +    node.succeed(
> +        f"test $(find /var/lib/acme/.lego/accounts -type f -exec {stat} {{}} \\;"
> +        f" | tee /dev/stderr | grep -v '600 acme {group}' | wc -l) -eq 0"
> +    )
> +
> +# BackoffTracker provides a robust system for handling test retries
> +class BackoffTracker(object):

Small Python 2 leftover:
```suggestion
class BackoffTracker:
```
