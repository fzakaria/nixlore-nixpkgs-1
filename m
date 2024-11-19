From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] containerd: 1.7.23 -> 2.0.0
Date: Tue, 19 Nov 2024 17:38:59 +0000
Message-ID: <356618.r2446180090@nixpkgs.nixlore.dev>
In-Reply-To: <356618@nixpkgs.nixlore.dev>
References: <356618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356618#pullrequestreview-2446180090
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cross compilation issues have been fixed by moving back to buildGoModule

Wait, what? Or do you mean there is no need to manually set golang-specific attributes anymore? Like `-trimpath`

> they're also tested on both Darwin and Linux now!

I really don't think anyone will try to build containerd with darwin->linux cross, and currently there is no triggers for building darwin->linux cross stdenv and packages in hydra

Am I right in understanding that `containerd.tests.cross-amd64.{x86_64,aarch64}-darwin` attributes will be built in hydra? If so, that's not sounds cool, because it will just waste cpu time of darwin builders, storage of the cache.nixos.org... for packages that no one will use

About aarch64-linux on x86_64-linux... okay?

And I think (not 100% sure) you can guard the `go-md2man` package in `buildInputs` with `lib.optional withMan`

---
UPD: Ah I understand, `<drv>.tests` doesn't run in hydra, but I think darwin->linux cross test are not needed.

Also, maybe add cross-tests like this? https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/os-specific/linux/systemd/default.nix#L884
