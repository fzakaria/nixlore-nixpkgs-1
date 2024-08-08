From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Thu, 08 Aug 2024 14:21:46 +0000
Message-ID: <281331.rc1709621344@nixpkgs.nixlore.dev>
In-Reply-To: <281331.patch.050ccd60efea@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.patch.050ccd60efea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1709621344
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
> @@ -101,6 +106,122 @@ def __exit__(self, *_: Any) -> None:
> [...]
> +                                / "bin"
> +                                / "switch-to-configuration"
> +                            )
> +                            machine.succeed(f"{switch_cmd} test")
> +                            machine.start_command = start_cmd
> +                else:
> +                    self.logger.warning(
> +                        f"{start_cmd.machine_name} has multiple instances. This shouldn't be possible, but either way it's now ambiguous which to update."

```suggestion
                        f"Skipping the update of {start_cmd.machine_name}, because it has multiple instances. This shouldn't be possible, but either way it's now ambiguous which to update."
```
