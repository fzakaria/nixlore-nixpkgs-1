From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd-find-system-closure fails passing --symbolic to busybox ln
Date: Sun, 08 Dec 2024 22:14:13 +0000
Message-ID: <363385.c2526407617@nixpkgs.nixlore.dev>
In-Reply-To: <363385@nixpkgs.nixlore.dev>
References: <363385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363385#issuecomment-2526407617
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: busybox happens to be providing `ln` because my configuration also sets 

```nix
      boot.initrd.systemd.initrdBin = [
          (pkgs.busybox.overrideAttrs (o: {meta.priority = 0;}))
          # among other things
      ];
```

for ssh-ability, which up until something called ln with args bb doesn't understand worked well.

I think the initrd-find-system-closure.service script probably should still pull in coreutils-full using the PATH trick above to be resilient to users hitting themselves.
