From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchelfHook: fix --extra-args parsing
Date: Fri, 17 Nov 2023 14:33:25 +0000
Message-ID: <268034.rc1397407329@nixpkgs.nixlore.dev>
In-Reply-To: <268034.rc1397259927@nixpkgs.nixlore.dev>
References: <268034@nixpkgs.nixlore.dev> <268034.rc1397259927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268034#discussion_r1397407329
X-GitHub-Login: layus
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

That is also the semantics of "*", that is where I am confused.

Oh, I get it, this argument needs to receive arguments itself, as with `--no-clobber-old-sections` above, and argparse chokes on these. 

What about an `action="append"` and passing `--extra-args=--no-clobber-old-sections` instead ? Then  `--extra-args=` can be used multiple times, to escape the strange values. Because using "..." force you to use --extra-args as the last option, otherwise it also swallows valid argparse options. Like `--extra-args --no-clobber-old-sections --ignore-missing` will pass `--ignore-missing` to patchelf instead of passing it to the python script.
