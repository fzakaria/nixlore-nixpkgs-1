From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable systemd-machine-id-commit.service
Date: Tue, 17 Dec 2024 16:54:11 +0000
Message-ID: <351151.c2549025171@nixpkgs.nixlore.dev>
In-Reply-To: <351151@nixpkgs.nixlore.dev>
References: <351151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351151#issuecomment-2549025171
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you mind explaining the intention of that? I don't understand how this helps in any of the reported issues in the PR.

I believe there was some confusion about this, definitely on my end. Right now in nixpkgs we should be fine **without** any changes, there are no problems and a missing machine-id file is semantically equivalent to one that contains the string `uninitialized` (the documented newline doesn't matter for the check).

For those interested in preserving the machine-id at another location than `/etc/machine-id` there are different approaches that seem to work:
+ bind-mount an empty file from a desired location to `/etc/machine-id` but suppress the `systemd-machine-id-commit.service` (note: doing this in `boot.initrd.systemd` is **not** necessary as this service runs after switch-root)
+ bind-mount a file as above but with the content `uninitialized` from a desired location to `/etc/machine-id` to make use of [first boot semantics](https://www.freedesktop.org/software/systemd/man/latest/machine-id.html#First%20Boot%20Semantics)
+ create a symlink at `/etc/machine-id` targeting an `etc` directory at a desired prefix and patch the `systemd-commit-machine-id.service` to operate on the target prefix. This is a bit more complicated than suppressing the unit but it both adheres to firstboot semantics and avoids having a bind-mount targeting the lowerdir of an overlayfs when working with confext images.
