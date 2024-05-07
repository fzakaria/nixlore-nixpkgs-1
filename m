From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: package k3s-killall script
Date: Tue, 07 May 2024 09:32:57 +0000
Message-ID: <309099.c2097866900@nixpkgs.nixlore.dev>
In-Reply-To: <309099@nixpkgs.nixlore.dev>
References: <309099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309099#issuecomment-2097866900
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it helps, I think [there are some packages or options that mark a NixOS upgrade as "it needs to reboot"](https://nixos.org/manual/nixos/stable/#sec-upgrading-automatic).

If that makes sense and is possible, you can set k3s to trigger the "needs reboot" state when disabled. Rebooting will also kill all, and after the reboot no new systemd units should start, so IMHO that would fix the non-declarativity problem.

I think that a module could enable k3s-killall on system shutdown, similar to what is explained in https://github.com/NixOS/nixpkgs/issues/98090#issuecomment-1980273467. That module should be separate from the k3s module itself, because otherwise, disabling k3s would disable the killall module and it wouldn't kill after disabled.
