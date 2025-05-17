From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd dependency cycles should be able to cause a build failure
Date: Sat, 17 May 2025 01:52:12 +0000
Message-ID: <360426.c2887952067@nixpkgs.nixlore.dev>
In-Reply-To: <360426@nixpkgs.nixlore.dev>
References: <360426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360426#issuecomment-2887952067
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After applying `systemd.suppressedSystemUnits = lib.mkAfter [ "systemd-journald-audit.socket" ];`, [all of my machines build properly](https://hydra.cloud.bsocat.net/build/309329#tabs-constituents), which is nice and means that false positives seem a little less likely.

I then took a good look at *systemd-analyze* which it turns out also has a `--user` mode which uses XDG directories.
This unfortunately does not work though, because options like `DynamicUser` are not allowed in user mode.
With that in mind I just patched the whole thing to make it work.

Three examples that also used bubblewrap in their build ([midas](https://github.com/NixOS/nixpkgs/blob/481362d93dc5037c02967aa4ad7769d9aa4c0948/pkgs/applications/audio/midas/generic.nix), [bitwig-studio](https://github.com/NixOS/nixpkgs/blob/481362d93dc5037c02967aa4ad7769d9aa4c0948/pkgs/applications/audio/bitwig-studio/bitwig-wrapper.nix), [pixinsight](https://github.com/NixOS/nixpkgs/blob/481362d93dc5037c02967aa4ad7769d9aa4c0948/pkgs/applications/graphics/pixinsight/default.nix)) had no indication of preventing building them when namespaces are not available, other than having their platforms set to Linux only.
I don't think it's a good idea to make NixOS itself unbuildable on non-Linux systems (or Linux systems not supporting namespaces in the build environment), so any other solution would be appreciated.

Which is why I moved over to the patched systemd version instead.
The hack is terribly hacky, so I'd prefer literally any other solution, as long as it provides the same benefits over *bubblewrap*. 
Generally a solution not using *systemd-analyze* would also help of course.

With that said, I have no intention of interacting with the upstream systemd project, so if anyone wants to upstream this, be my guest.

I then realised that we could make the whole thing less fragile by going one step further and checking for any output from *systemd-analyze* which would have the added benefit of outputting warnings too, not needing to match on ANSI sequences, and showing the full output in the build logs ([`grep ^.` fulfills all that and provides an appropriate exit code](https://github.com/benaryorg/nixpkgs/commit/efe1cf1637d2a4abe94c6bdfb59f32aab09a7b8c)).
Note that I took extra steps to make sure that a failure of *systemd-analyze* itself would cause the build to err out too (without the info footer though), hence the weirdly written *if*.
This *still* [doesn't "fail" on any single of my machines](https://hydra.cloud.bsocat.net/build/309544#tabs-constituents), in fact [it actually found something](https://hydra.cloud.bsocat.net/build/309544/nixlog/20) that any of the previous runs missed (when running in *bubblewrap*).
So maybe just checking whether there's output at all is enough, and potentially beneficial over just checking for dependency cycles.
At the same time the flake used for testing now fails like this, which I find concise and usable.

```text
error: builder for '/nix/store/q0zmz5d9zwqxh0rd8mribpg2jgzbi7zf-system-units.drv' failed with exit code 1;
       last 8 log lines:
       > c.service: Found ordering cycle on a.service/start
       > c.service: Found dependency on b.service/start
       > c.service: Found dependency on c.service/start
       > c.service: Job a.service/start deleted to break ordering cycle starting with c.service/start
       > Failed to add a watch for /run/systemd/ask-password: No such file or directory
       >
       > Failed to verify systemd configuration.
       > You can disable this check using `systemd.verifyDefaultTarget`.
       For full logs, run 'nix log /nix/store/q0zmz5d9zwqxh0rd8mribpg2jgzbi7zf-system-units.drv'.
error: 1 dependencies of derivation '/nix/store/vdq5jg1k68nrvlk78073i746p1qwpy2c-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5mh4sqba0q1zi3sfgifr36ccwqpnpb2r-nixos-system-nixos-25.11.20250517.dirty.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5cdgwbcsam11gg38xs72dy5b9rzk9mhh-run-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g07m77fggradk2kzhs87q6b5vlhxww5r-closure-info.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d46zq1gbc3wqnzjw3pv1s33bfmdd9y82-nixos-vm.drv' failed to build
```

If anyone wants to use that code to make this into a PR, or as mentioned above upstream a better version of this hack into systemd, I'd be happy about getting mentioned as author or co-author, but I don't think I have the capacity to really expand this hack to something mergeable right now.
I'll just keep monkey-patching this into nixpkgs for my own infra.

And now please excuse me, I have some unit files to fix it seems.

---

*Edit*: patched systemd also doesn't complain about *systemd-journald-audit.socket* anymore *on physical machines, and VMs probably*, (where it has a `ListenNetlink` setting). Containers (i.e. LXC) [still fail to build](https://hydra.cloud.bsocat.net/build/310019/nixlog/1). This is because [the unit is *added* on non-containers](https://github.com/NixOS/nixpkgs/blob/8126b7d5ccb711d82b3bffdffc2f542b16cff2cf/nixos/modules/system/boot/systemd/journald.nix#L130) but [the setting below that](https://github.com/NixOS/nixpkgs/blob/8126b7d5ccb711d82b3bffdffc2f542b16cff2cf/nixos/modules/system/boot/systemd/journald.nix#L136) applies to containers to, which cause the file to be created with only a *WantedBy* and no other settings. So this is a problem on our end. The exit code of *systemd-analyze* is still 0 despite finding fatal errors so.… yeah.
