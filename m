From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Wed, 31 Jul 2024 16:41:03 +0000
Message-ID: <281331.rc1698810520@nixpkgs.nixlore.dev>
In-Reply-To: <281331.rc1698063774@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.rc1698063774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1698810520
X-GitHub-Login: Radvendii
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

> If I understand correctly, with N machines running, we still need to stop all of them before executing rebuild(...)

No! This is only if you **delete** a machine from the test, communicating that you no longer want it to be there at all.

If you **change** the config of a machine, it will do the equivalent of running `nixos-rebuild switch` on that machine. Namely, it will build the new configuration and run `<new-configuration-store-path>/system/bin/switch-to-configuration test` on the running VM
