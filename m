From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd dependency cycles should be able to cause a build failure
Date: Fri, 16 May 2025 23:11:20 +0000
Message-ID: <360426.c2887824940@nixpkgs.nixlore.dev>
In-Reply-To: <360426@nixpkgs.nixlore.dev>
References: <360426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360426#issuecomment-2887824940
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have a look at the patch I just attached to my previous comment. It should (if it works) still show the output of the command. That part I'm pretty confident in.

The way just seems kind of roundabout, especially with all the *echo*s, but that's just my opinion.

> The presence of `--root` would suggest to me that it would can be made to work without /run but I haven't tried it.

I tried that earlier today and it didn't work, but that was somewhere along the way, I can test that once more.
Note that like all systemd tooling this one will print all the options for all the subcommands, so `--root` may not even be related to `verify`.

*Edit*:

I just reran using the option, but in retrospect I checked the systemd code earlier and the `/run` reference is absolutely hardcoded, and I see no way to change it without patching the systemd source (i.e. no envvar or such), so I would be surprised to hear otherwise.
Either way, just confirmed that the option doesn't do anything.
This is directly from the build logs with `set -x` above the actual invocation (not your invocation verbatim, but one that should run nonetheless).

```text
system-units> +++ env SYSTEMD_LOG_LEVEL=debug /nix/store/if9z6wmzmb07j63c02mvfkhn1mw1w5p4-systemd-257.5/bin/systemd-analyze --root=/build verify --no-pager --man=no --recursive-errors=yes /nix/store/jwvx4aa96h3v179nda2bs32xx7xgm2r5-system-units/multi-user.target
system-units> statfs("/sys/fs/cgroup/") failed: No such file or directory
system-units> statfs("/sys/fs/cgroup/") failed: No such file or directory
system-units> Failed to detect cgroup namespace: No such file or directory
system-units> Running in a pid namespace, assuming unknown container manager.
system-units> Found container virtualization container-other.
system-units> Starting manager...
system-units> Failed to create directory '/run/systemd/': No such file or directory
```

> […] just trying to avoid the issues around `systemd-journald-audit.socket` but that should probably just be fixed upstream.

I can imagine that being something on our end as well (i.e. upstream telling you to use an override file to inject one of the options since there's no reasonable default), but yes, regardless of where that originates from, it should be fixed.
Plus we can't even ignore that error since it's a fatal one terminating execution.

Again, everything being an "as far as I can tell" until anyone double checks this on their end.
