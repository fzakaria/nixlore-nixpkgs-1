From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Thu, 08 Aug 2024 18:15:13 +0000
Message-ID: <281331.rc1710045374@nixpkgs.nixlore.dev>
In-Reply-To: <281331.rc1709642589@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.rc1709642589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1710045374
X-GitHub-Login: Radvendii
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

We don't have access to the nixos configuration here, only the built output. We could check for the presence of the store path, and if it doesn't exist produce a helpful error message that points to this as a likely culprit. Were you imagining something else?

Always forwarding the host store to `/root/host-store` seems like a big change for only this purpose. It seems not very common to set `useNixStoreImage` in tests, and IIUC it's only for performance purposes, so it can be turned off while interactively developing the test.

That being said, my feelings against adding `/root/host-store` are not strong, so if you or other people feel like it is a good change, I'm happy to add it in.
