From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] test-driver: Implement debugging breakpoint hooks
Date: Thu, 03 Jul 2025 13:31:30 +0000
Message-ID: <422066.rc2182802867@nixpkgs.nixlore.dev>
In-Reply-To: <422066.patch.d6b326d6590f@nixpkgs.nixlore.dev>
References: <422066@nixpkgs.nixlore.dev> <422066.patch.d6b326d6590f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422066#discussion_r2182802867
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
> @@ -65,6 +66,11 @@ def main() -> None:
>          help="drop into a python repl and run the tests interactively",
>          action=argparse.BooleanOptionalAction,
>      )
> +    arg_parser.add_argument(
> +        "--debug-hook",
> +        help="Enable interactive debugging breakpoints for sandboxed runs",
> +        action=argparse.BooleanOptionalAction,
> +    )

note to self: add some code that checks that -I and --debug-hook aren't set at the same time (or hide the --debug-hook flag) because they don't make a lot of sense in combination.
