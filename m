From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_keybase/kbfs/keybase-gui_6.2.3_=E2=86=92_6.?= =?utf-8?q?2.4?=
Date: Sat, 17 Feb 2024 20:10:32 +0000
Message-ID: <278277.c1950297761@nixpkgs.nixlore.dev>
In-Reply-To: <278277@nixpkgs.nixlore.dev>
References: <278277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278277#issuecomment-1950297761
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @seanparsons, you can set:
> 
> ```
> systemd.user.services.kbfs.Service.PrivateTmp = lib.mkForce false;
> ```
> 
> (cc @kf5grd, this is cleaner than forking the whole module definition)

It looks like it should be:

```
systemd.user.services.kbfs.serviceConfig.PrivateTmp = lib.mkForce false;
```

Which does work for whatever reason.
