From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Wed, 31 Jul 2024 07:51:43 +0000
Message-ID: <281331.rc1698063774@nixpkgs.nixlore.dev>
In-Reply-To: <281331.patch.050ccd60efea@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.patch.050ccd60efea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1698063774
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
> @@ -101,6 +106,122 @@ def __exit__(self, *_: Any) -> None:
> [...]
> +
> +            # delete machines that are no longer part of the test
> +            to_del = []
> +            for idx, machine in enumerate(self.machines):
> +                if machine.name not in names:
> +                    if machine.is_up():
> +                        self.logger.warning(
> +                            f"{machine.name} removed from the test, but it's running so we're not going to shut it down automatically. Call driver.machines[\"{machine.name}\"].stop() and re-run rebuild() to remove."

If I understand correctly, with N machines running, we still need to stop all of them before executing `rebuild(...)`. This approach doesn’t seem significantly more advantageous than stopping the entire driver and rerunning it with the `--keep-vm-state` parameter. This way, the interactive shell history and the VMs’ disks remain intact for the next run. The most important difference is that machines that are not stopped remain running with all their state in RAM if that is of value for some scenario, right?

Could you please elaborate on your specific use case and the exact benefits you see from this additional complexity? Understanding this will help evaluate if the added complexity is justified.
