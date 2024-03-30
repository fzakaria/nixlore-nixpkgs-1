From: "Hayajiro" <Hayajiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xz: 5.4.6 -> 5.6.1"
Date: Sat, 30 Mar 2024 00:27:37 +0000
Message-ID: <300028.c2027843121@nixpkgs.nixlore.dev>
In-Reply-To: <300028@nixpkgs.nixlore.dev>
References: <300028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300028#issuecomment-2027843121
X-GitHub-Login: Hayajiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like security issues like this should be put into unstable quicker is there not a process for this? I am running a infected version seemingly and just updated my system after discovering this, seems my only option is to switch to master branch

Given the currently available information, the version of xz 5.6.1 that's available in nixpkgs does **not** contain the exploit code. And even if it would, it wouldn't trigger on the host systems due to the condition that `argv[0] == /usr/sbin/sshd`. As such, forcefully pushing this before it's available in the binary cache (resulting in massive rebuilds for everyone) seems unreasonable.

However, I understand (and feel the same) that there should be mechanisms in place for when a critical issue arrises that **does** affect NixOS. Perhaps it is an option to update nixpkgs even though binaries aren't available yet? That way, users would get the update ASAP, even if this means local rebuilds for the time being.

Another thing I've noticed: Did the security team not get a notice about this issue beforehand? Distros like Arch got a security notice [at least one day before the vulnerability was disclosed](https://gitlab.archlinux.org/archlinux/packaging/packages/xz/-/commit/881385757abdc39d3cfea1c3e34ec09f637424ad). Or was this a deliberate decision given that binaries from nixpkgs don't seem to be affected?
