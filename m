From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Fri, 09 Aug 2024 15:05:18 +0000
Message-ID: <281331.rc1711642366@nixpkgs.nixlore.dev>
In-Reply-To: <281331.patch.050ccd60efea@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.patch.050ccd60efea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1711642366
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
> @@ -101,6 +106,121 @@ def __exit__(self, *_: Any) -> None:
> [...]
> +            text=True,
> +        )
> +        (
> +            start_scripts,
> +            vlans_str,
> +            testscript,
> +            output_directory,
> +        ) = new_driver_info.rstrip().split("\n")

I think it would be better to write these arguments in JSON in the interactive driver derivation output instead. This way we don't have less stuff to run outside of the sandbox, and less guessing about the binary path and its arguments.

You could even add a separate derivation that only outputs this JSON to avoid having to fetch new versions of host packages (qemu) that we won't use here anyway.
