From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.3.6.6315 -> 6.3.10.7150
Date: Thu, 02 Jan 2025 11:27:18 +0000
Message-ID: <369514.c2567630235@nixpkgs.nixlore.dev>
In-Reply-To: <369514@nixpkgs.nixlore.dev>
References: <369514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369514#issuecomment-2567630235
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this version twice:

* once after cherry-picking the commit onto [recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/commit/88195a94f390381c6afcdaa933c2f6ff93959cb4)
* once after cherry-picking the commit onto [recent `nixos-24.11`](https://github.com/NixOS/nixpkgs/commit/edf04b75c13c2ac0e54df5ec5c543e300f76f1c9) (with conflicts resolved in favor of the newest version number and hash)

Tested on a NixOS 24.11 installation, within an X11/plasma5 desktop with PulseAudio.

Unfortunatelly, `zoom-us` crashes as soon as I start it.  My first try crashed the machine after zoom immediatelly ate all RAM and swap.  Then I tested both builds within a shell spawned by `systemd-run --user -p MemoryMax=20G -p MemorySwapMax=2G -p CPUQuota=800% -S` to protect my system from crashing again.  After starting the `zoom-us` binary, the shell terminated and systemd reported `Finished with result: oom-kill`.

After zoom got terminated, the file `~/.zoom/logs/zoom_stdout_stderr.log` reads

```
ZoomLauncher started.
Zoom path is: /nix/store/a696i768ay8842zj4clv9i062zswprh6-zoom-6.3.1.5673/opt/zoom
cmd line:
Start subprocess: /nix/store/a696i768ay8842zj4clv9i062zswprh6-zoom-6.3.1.5673/opt/zoom/zoom sucessfully,  process pid: 17812
```

There are no other files in `~/.zoom/logs`.

I can't tell if either this zoom-version is broken, or if something around patchelf breaks here.
