From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Thu, 08 Aug 2024 14:19:49 +0000
Message-ID: <281331.rc1709617469@nixpkgs.nixlore.dev>
In-Reply-To: <281331.patch.050ccd60efea@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.patch.050ccd60efea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1709617469
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
> @@ -101,6 +106,122 @@ def __exit__(self, *_: Any) -> None:
> [...]
> +                            f"{start_cmd.machine_name} updated. switching to new configuration"
> +                        ):
> +                            # TODO: assuming things are at well-known paths isn't great
> +                            switch_cmd = (
> +                                Path(start_cmd._cmd).parent.parent
> +                                / "system"
> +                                / "bin"
> +                                / "switch-to-configuration"

The final part of this path is documented in a couple of places in the NixOS manual, so that won't be much of a problem.
