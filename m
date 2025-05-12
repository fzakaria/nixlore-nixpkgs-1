From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: exit early if /dev/vhost-vsock isn't available
Date: Mon, 12 May 2025 13:41:34 +0000
Message-ID: <406455.rc2084707019@nixpkgs.nixlore.dev>
In-Reply-To: <406455@nixpkgs.nixlore.dev>
References: <406455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406455#discussion_r2084707019
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
> @@ -142,12 +143,22 @@ def main() -> None:
> [...]
>                  user_ns=driver.test_symbols(),
>                  history_filename=history_path,
>              )  # type:ignore
>          else:
> +            if args.dump_vsocks and not Path("/dev/vhost-vsock").is_char_device():
> +                logger.error(
> +                    "`/dev/vhost-vsock` doesn't exist, but vsock backdoor is enabled for a non-interactive run. Are you trying to run a VM test in the sandbox with `sshBackdoor.enable = true;`?"
> +                )

looking at https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/testing/interactive.nix, i think we could simply add an assertion that fires if the backdoor was enabled in the non-interactive config part and warn/fail about it.

this would be good because:

- it provides actionable feedback on what is wrong and how to fix it
- we can remove run time code from the python driver as the case we need to defend against is illegal to express.
