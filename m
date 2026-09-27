From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-serve: wrapper for SSH ForceCommand
Date: Sun, 27 Sep 2026 10:16:59 +0000
Message-ID: <413627.rc4114959080@nixpkgs.nixlore.dev>
In-Reply-To: <413627.patch.23e34a0cf976@nixpkgs.nixlore.dev>
References: <413627@nixpkgs.nixlore.dev> <413627.patch.23e34a0cf976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413627#discussion_r4114959080
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-ssh-serve.nix b/nixos/modules/services/misc/nix-ssh-serve.nix
> @@ -6,11 +6,42 @@
> [...]
> +            *)
> +              printf "not running unknown command '%s'\\n" "$1" >&2
> +              exit 1
> +          esac
> +        }
> +
> +        # implementations may pass a command directly, however some implementations pass "bash" as the command to run interactively
> +        if test -n "''${SSH_ORIGINAL_COMMAND:+x}" && test "$SSH_ORIGINAL_COMMAND" != bash; then

```suggestion
        if [[ "$SSH_ORIGINAL_COMMAND" != bash ]]; then
```

Using `[[ ... ]]` is mostly personal preference; removing the `test -n "''${SSH_ORIGINA_COMMAND:+x}"` is the key part, as I think that would never change the behaviour of this test.
