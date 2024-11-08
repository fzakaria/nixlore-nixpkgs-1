From: "JakeHillion" <JakeHillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resilio: set rslsync gid
Date: Fri, 08 Nov 2024 19:05:38 +0000
Message-ID: <350055.c2465555493@nixpkgs.nixlore.dev>
In-Reply-To: <350055@nixpkgs.nixlore.dev>
References: <350055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350055#issuecomment-2465555493
X-GitHub-Login: JakeHillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There are no maintainers listed for the nixos module, I am willing to add myself but not sure what the etiquette is there.
> 
> You can add yourself as maintainer anywhere you want really. It is of course a good idea to also ask the maintainers of the package if they want to be maintainers too.

Thanks! I'll throw up a separate PR to do that, I do use this package quite extensively so I'd rather it had a maintainer attached.

> Does this change impact backward compatibility with existing installations? (e.g. if the service creates any permanent files where the group owner matters)

No, with one caveat. On a normal NixOS install you hit:

https://github.com/NixOS/nixpkgs/blob/b50cd02c4e76f111c38fe9ac11ff8ba326de416a/nixos/modules/config/update-users-groups.pl#L158 

I don't have an example for the GID line and don't want to break a host to get it, but for the UID version it shows up as:

`warning: not applying UID change of user ‘jake’ (1001 -> 1000) in /etc/passwd`

When you switch. The machine has picked a number the first time and it's stored in `/var/lib/nixos`, if you later set an explicit one in the NixOS config it's ignored to not mess up file ownership.

The caveat is running with impermanence, where you instead get warnings like:

```
trace: warning: environment.persistence:
    Neither /var/lib/nixos nor any of its parents are
    persisted. This means all users/groups without
    specified uids/gids will have them reassigned on
    reboot.
    The following users are missing a uid:
      dhcpcd
      heisenbridge
      nscd
      sshd
      systemd-oom

    The following groups are missing a gid:
      dhcpcd
      heisenbridge
      nscd
      podman
      rslsync
      sshd
      systemd-coredump
      systemd-oom
```

Impermenance with not-fixed IDs means the IDs are selected as if it is the first time every boot, deterministically for a given NixOS config. Any changes to the users or groups on a system have a chance of changing this ordering which can mess things up. There's no way of knowing which last ID was picked, so pinning here does have a chance of breaking users running impermanence who choose to not persist `/var/lib/nixos`. I still think this change is net-positive for those impermenance users (of which I am one).

Thanks for your review!
