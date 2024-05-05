From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: fix switching from dbus-broker to dbus
Date: Sun, 05 May 2024 16:37:04 +0000
Message-ID: <309068.c2094870745@nixpkgs.nixlore.dev>
In-Reply-To: <309068@nixpkgs.nixlore.dev>
References: <309068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309068#issuecomment-2094870745
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, let me clarify accurately.

I have a mixture of machines, some 23.11, some 23.05 and some unstable. In a desparation to try and get the systems working again, I set `services.dbus.implementation = "broker"`, believing that reverting the revert would fix things. But setting the dbus implementation to broker on 23.11 and earlier, simply introduces this bug to all of them, with no way out.

Now,  I just reintroduced the issue into a machine, and this PR did not fix the issue on running machines. The below log is what happens when getting an effected machine to use this PR

```
 '/nix/store/ibjsvc6fj9mlwss5x7fxb3b43spnmhm4-system-path/bin/busctl --json=short call org.freedesktop.systemd1 /org/freedesktop/systemd1 org.freedesktop.systemd1.Manager ListUnitsByPatterns asas 0 0' exited with value 1 at /nix/var/nix/profiles/system/bin/switch-to-configuration line 145.
```
