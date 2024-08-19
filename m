From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab test reliably hangs with erofs-utils 1.8.1
Date: Mon, 19 Aug 2024 13:30:54 +0000
Message-ID: <335611.c2296586823@nixpkgs.nixlore.dev>
In-Reply-To: <335611@nixpkgs.nixlore.dev>
References: <335611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335611#issuecomment-2296586823
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry about that!

If you have Nix installed on a Linux machine, or a NixOS VM handy, `nix build --extra-experimental-features 'nix-command flakes' -L github:NixOS/nixpkgs/c49d0387e0b2ee9a53f5298eaaa6b2d37809962f#nixosTests.gitlab` should reproduce the test failure. However, I realize that’s not terribly convenient. The [source of the test is here](https://github.com/NixOS/nixpkgs/blob/00221e9e2e61401536db333db2df87ddb76ea7b3/nixos/tests/gitlab.nix), ~~but the call to `mke2fs` that hangs forever on 1.8.1 (but not on 1.7.1) is probably [here, inside our testing infrastructure](https://github.com/NixOS/nixpkgs/blob/00221e9e2e61401536db333db2df87ddb76ea7b3/nixos/tests/common/auto-format-root-device.nix#L26) – we use `mke2fs` to create ext4 filesystem images for our tests, so most likely there was some regression there.~~ (Sorry, no, that’s of course part of `e2fsprogs`, so I really don’t have any idea why the erofs-utils upgrade caused us issues. I know we use erofs inside our VM and testing machinery, but I don’t know exactly where. Most likely whatever is hanging actually comes after the `mke2fs` call.)

We don’t currently have any idea why this happens for this specific test, but we know that it happens reliably and across multiple platforms.

None of this is very digestible or easy to debug for someone who isn’t experienced with Nix(OS), so I was hoping one of our contributors would be able to make a more minimal reproducer to be able to send upstream, or even figure out the bug. I just put this issue up as we were having to revert the upgrade in a hurry to unblock updates for users and I didn’t want it to be forgotten about. I don’t have the time myself to try and make a minimal reproducer, but please let me know if there’s anything else I could do that would be helpful.
