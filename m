From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchelfHook: fix --extra-args parsing
Date: Fri, 17 Nov 2023 13:00:03 +0000
Message-ID: <268034.rc1397268009@nixpkgs.nixlore.dev>
In-Reply-To: <268034.rc1397259927@nixpkgs.nixlore.dev>
References: <268034@nixpkgs.nixlore.dev> <268034.rc1397259927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268034#discussion_r1397268009
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -336,7 +336,7 @@ def main() -> None:
>      )
>      parser.add_argument(
>          "--extra-args",
> -        nargs="*",
> +        nargs="...",

It's a weird "hidden" feature - it basically means "interpret the rest of the arguments as values for this option", so `--extra-args --beep --boop` is parsed as `extra_args = ["--beep", "--boop"]`.
