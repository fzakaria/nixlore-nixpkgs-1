From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inconsistency between `systemd.services.script` and `systemd.services.serviceConfig.ExecStart`
Date: Fri, 20 Oct 2023 00:15:59 +0000
Message-ID: <262169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262169
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

in `systemd` services we automatically populate `PATH` with a few basic packages (`coreutils`, `findutils`, `gnugrep`, `gnused`, `systemd`) such that writing `systemd.services.foo.script = "ls -l";` or `systemd.services.foo.script = "systemctl --version";` works

at the same time, writing `systemd.services.foo.serviceConfig.ExecStart = "ls -l";` does not work as `coreutils` isn't on the path of `ExecStart`... yet `systemd.services.foo.serviceConfig.ExecStart = "systemctl --version";` does because `systemd` is on the path of `ExecStart`... :thinking:

there is an inconsistency here because the effective path of `ExecStart` is `[ systemd ]` while the effective path of `script` is `[ coreutils findutils gnugrep gnused systemd ]`

by itself maybe this doesn't matter much... but when we add `systemd.services.<name>.path` into the mix the inconsistency grows - now `script` can do all sorts of things while `ExecStart` cannot

**if** this inconsistency is seen as a problem [ExecSearchPath](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#ExecSearchPath=) might be worth utilizing to create a consistent experience between `script` and `ExecStart`

i'm not sure this is a problem... but i thought i would post here for discussion/visibility - so any thoughts, @NixOS/systemd?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262169
