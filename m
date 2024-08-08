From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Thu, 08 Aug 2024 14:30:59 +0000
Message-ID: <281331.rc1709642589@nixpkgs.nixlore.dev>
In-Reply-To: <281331.patch.050ccd60efea@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.patch.050ccd60efea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1709642589
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
> @@ -101,6 +106,122 @@ def __exit__(self, *_: Any) -> None:
> [...]
> +                            # TODO: assuming things are at well-known paths isn't great
> +                            switch_cmd = (
> +                                Path(start_cmd._cmd).parent.parent
> +                                / "system"
> +                                / "bin"
> +                                / "switch-to-configuration"
> +                            )
> +                            machine.succeed(f"{switch_cmd} test")

This only works if the host store is forwarded into the VM.
If the VM is completely image based, the new store paths will have to be copied in.
What if we always forward the host store to `/root/host-store` in the guests? No sane program will find it there, so it doesn't affect the purity or performance of the test, but it does allow us to do a `nix copy` just for the purpose of making this work.
This should error out early if https://github.com/NixOS/nixpkgs/blob/883180e6550c1723395a3a342f830bfc5c371f6b/nixos/modules/virtualisation/qemu-vm.nix#L771
