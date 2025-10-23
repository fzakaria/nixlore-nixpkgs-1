From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd dependency cycles should be able to cause a build failure
Date: Thu, 23 Oct 2025 07:47:41 +0000
Message-ID: <360426.c3435584827@nixpkgs.nixlore.dev>
In-Reply-To: <360426@nixpkgs.nixlore.dev>
References: <360426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360426#issuecomment-3435584827
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This code just failed on me as the patch doesn't apply cleanly on *nixos-unstable* anymore, however it was due to a minor merge conflict [due to added headers upstream](https://github.com/systemd/systemd/commit/4bde87437a17ae210f5690adc2d67b6e44da1cd8).
I've rebased the patch onto *systemd* and pushed a new version of the patch onto [the above mentioned branch](https://github.com/benaryorg/nixpkgs/tree/systemd-cycle-detection) of *nixpkgs* ([prior commit](https://github.com/benaryorg/nixpkgs/commit/31c28724e55efa8ad7e8e87f54215efe016d0f34), [current commit](https://github.com/benaryorg/nixpkgs/commit/3d54d6b17c152af709936e4a861b7a9a4a8225f8)).
The reproducer from above still works (read: fails to build), and [my infra is currently building using the patch](https://hydra.cloud.bsocat.net/build/507316#tabs-constituents)[^ceph].

[^ceph]: There are currently a few rough edges on those builds due to Ceph build failures, so this might fail for reasons other than the patch.

That said, the code has been running smoothly on my infra ever since I got the original version working in this issue, however I didn't have any positives (neither true nor false) at all, so I can't vouch for it actually catching issues other than the specific one the producer causes (such as warnings for instance).

reproducer build failure with patch
```text
system-units> building '/nix/store/rcxxf400z96mhv307hkx7f7m718v8d83-system-units.drv'
system-units> b.service: Found ordering cycle: c.service/start after a.service/start after b.service/start - after c.service
system-units> b.service: Job c.service/start deleted to break ordering cycle starting with b.service/start
system-units> Failed to add a watch for /run/systemd/ask-password: No such file or directory
system-units>
system-units> Failed to verify systemd configuration.
system-units> You can disable this check using `systemd.verifyDefaultTarget`.
error: builder for '/nix/store/rcxxf400z96mhv307hkx7f7m718v8d83-system-units.drv' failed with exit code 1;
```
