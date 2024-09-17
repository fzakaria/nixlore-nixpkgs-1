From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Tue, 17 Sep 2024 14:14:18 +0000
Message-ID: <281331.rc1763330709@nixpkgs.nixlore.dev>
In-Reply-To: <281331.patch.050ccd60efea@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.patch.050ccd60efea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1763330709
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
> @@ -101,6 +110,153 @@ def __exit__(self, *_: Any) -> None:
> [...]
> +                                    / "bin"
> +                                    / "switch-to-configuration"
> +                                )
> +                                machine.succeed(f"{switch_cmd} test")
> +                                machine.start_command = start_cmd
> +                else:
> +                    self.logger.error(
> +                        f"Skipping the update of {start_cmd.machine_name}, because there are mltiple machines with that name. This shouldn't be possible, and is an error in the testing framework."

```suggestion
                        f"Skipping the update of {start_cmd.machine_name}, because there are multiple machines with that name. This shouldn't be possible, and is an error in the testing framework."
```
