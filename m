From: "danieru-desu" <danieru-desu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: messages about fd8 and fd9 leaking during stage 1
Date: Sat, 12 Oct 2024 08:05:03 +0000
Message-ID: <342082.c2408449721@nixpkgs.nixlore.dev>
In-Reply-To: <342082@nixpkgs.nixlore.dev>
References: <342082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342082#issuecomment-2408449721
X-GitHub-Login: danieru-desu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see these lines in my `dmesg`:
> 
> ```
> [    4.552514] stage-1-init: [Thu Oct 10 11:33:33 UTC 2024] starting device mapper and LVM...
> [    4.553348] stage-1-init: [Thu Oct 10 11:33:33 UTC 2024] File descriptor 8 (/dev/console) leaked on lvm invocation. Parent PID 1: /nix/store/p9sh99fbikahz9l08ry64wpgvcz5qmww-extra-utils/bin/ash
> [    4.554097] stage-1-init: [Thu Oct 10 11:33:33 UTC 2024] File descriptor 9 (/dev/console) leaked on lvm invocation. Parent PID 1: /nix/store/p9sh99fbikahz9l08ry64wpgvcz5qmww-extra-utils/bin/ash
> ```
> 
> I use ZFS and have explicitly disabled lvm from my system with `services.lvm.enable = false;` ([default](https://search.nixos.org/options?channel=unstable&show=services.lvm.enable&from=0&size=50&sort=relevance&type=packages&query=lvm) is `true`) but it seems it is still used? Or the dmesg message is wrong?

as far as i understand, it's hardcoded into stage 1, you can't really disable it in there
