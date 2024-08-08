From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Thu, 08 Aug 2024 18:19:11 +0000
Message-ID: <281331.rc1710050901@nixpkgs.nixlore.dev>
In-Reply-To: <281331.rc1709619808@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.rc1709619808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1710050901
X-GitHub-Login: Radvendii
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

I'm not sure how this would happen so I'm not sure what would be useful info. If it does happen it's certainly a bug in the testing framework and not a problem with the user's code. Maybe I should say that explicitly.
