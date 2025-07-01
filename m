From: "simaotwx" <simaotwx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: missing systemd-sysupdated service
Date: Tue, 01 Jul 2025 08:08:42 +0000
Message-ID: <420485.c3022476188@nixpkgs.nixlore.dev>
In-Reply-To: <420485@nixpkgs.nixlore.dev>
References: <420485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420485#issuecomment-3022476188
X-GitHub-Login: simaotwx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For systemd-sysupdated to pick up the transfers they must be placed in /usr/lib/sysupdate.d instead of /etc/sysupdate.d as currently used for system-sysupdate. I don't know if this can be changed. There is a SYSCONF_DIR in the source code but I'm too unfamiliar with it to understand it.

I added this code to make sure the host target is shown:

```
    systemd.tmpfiles.rules = [
      "d /usr/lib/sysupdate.d 0755 root root -"
      "L+ /usr/lib/sysupdate.d/10-uki.conf - - - - /etc/static/sysupdate.d/10-uki.conf"
      "L+ /usr/lib/sysupdate.d/20-store.conf - - - - /etc/static/sysupdate.d/20-store.conf"
    ];
```

This could probably be simplified but should be enough to provide you with what you need to make it work.
