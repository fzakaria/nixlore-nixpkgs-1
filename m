From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Tue, 30 Jul 2024 15:10:58 +0000
Message-ID: <281331.c2258591052@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#issuecomment-2258591052
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've completley reworked how this PR functions. No jumphosts, no sshing, no modification of the machines in the test.

Instead, I've added a method to the driver, `rebuild()` which will run a rebuild command and then get information from the produced executable about how to update the driver.

It then does that update, by changing fields on the machines, adding new machines and removing old ones, and running nixos-rebuild on machines whose configurations have changed.

I've also added a flag to the driver for internal use which just produces that information needed to update.

There's a little bit of "magic" going on where we assume the path of the new driver executable will be the same as the one we're running now. This works well with `nix-build` and `nix build` which modify the `result/` symlink, but for instance it will not work if you `nix run .#nixosTests.foo.driverInteractive` directly, since no `result/` symlink is produced. I think this is an okay balance of convenience to magic, especially since you can override the `exe` path if needed.
