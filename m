From: "rrix" <rrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantalaimon: add glib typelib to GI_TYPELIB_PATH
Date: Mon, 10 Jun 2024 22:24:51 +0000
Message-ID: <318904.c2159410532@nixpkgs.nixlore.dev>
In-Reply-To: <318904@nixpkgs.nixlore.dev>
References: <318904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318904#issuecomment-2159410532
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should use `wrapGAppsNoGuiHook` + `gobject-introspection` in `nativeBuildInputs` instead. 

Ack, neat.

> Also will need to prevent double-wrapping

idk how to do that but you're right.

```
[rrix@virtuous-cassette:~/Code/nixpkgs]$ ls -alh /nix/store/kxddbaf1w5wwwfpi02fscmqfmc6jfgqz-pantalaimon-0.10.5/bin/
total 37K
dr-xr-xr-x 2 root root    8 Dec 31  1969 .
dr-xr-xr-x 6 root root    6 Dec 31  1969 ..
-r-xr-xr-x 1 root root  16K Dec 31  1969 panctl
-r-xr-xr-x 1 root root  16K Dec 31  1969 .panctl-wrapped
-r-xr-xr-x 1 root root 6.6K Dec 31  1969 ..panctl-wrapped-wrapped
-r-xr-xr-x 1 root root  16K Dec 31  1969 pantalaimon
-r-xr-xr-x 1 root root  16K Dec 31  1969 .pantalaimon-wrapped
-r-xr-xr-x 1 root root 6.6K Dec 31  1969 ..pantalaimon-wrapped-wrapped
```
