From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-serve: wrapper for SSH ForceCommand
Date: Sun, 27 Sep 2026 23:37:51 +0000
Message-ID: <413627.rc4117475745@nixpkgs.nixlore.dev>
In-Reply-To: <413627.rc4114959080@nixpkgs.nixlore.dev>
References: <413627@nixpkgs.nixlore.dev> <413627.rc4114959080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413627#discussion_r4117475745
X-GitHub-Login: benaryorg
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

`test -n "${SSH_ORIGINAL_COMMAND:+x}"` tests for `SSH_ORIGINAL_COMMAND` being unset or empty.
If this script were called without that environment variable present, then in the version currently present in the PR, it will skip over this branch and into the else.
The proposed code *in isolation* would make it evaluate the empty string which would most likely not be part of the allowed commands.
However, given that *writeShellApplication* introduces `nounset` as a setting, this would still keep the original behaviour in terms of branch logic, however it would do so with a warning written to stderr (which in case of SSH is stdout on the client side in most scenarios), which for something like a Nix implementation is not unlikely to cause errors on the client side given that this is non-protocol text.
Unless the underlying machinery were to be switched to something without `nounset`, then the code must make sure to never use a variable without testing whether or not it is set first (or providing a default, see below).

personal note
I prefer writing tests like these using `test` builtin rather than the `[[` syntax not for the reason of readability, but clarity.
The code using test runs two explicit checks: is it set and non-null?, and is it something other than `bash`?
The only way to get the same behaviour would be by using a default value and comparing `${SSH_ORIGINAL_COMMAND:-bash}` to `bash`, which would obscure the first check.

As an aside; `[[` is syntax, so string interpolation is not required, and the form `[[ $SSH_ORIGINAL_COMMAND != bash ]]` would appropriate.
Since that makes it behave different than any other bit of shell scripting, I am intentionally avoiding it.
