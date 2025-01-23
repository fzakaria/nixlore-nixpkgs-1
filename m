From: "radex" <radex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: fails to start at aarch64-linux
Date: Thu, 23 Jan 2025 21:27:12 +0000
Message-ID: <295363.c2611051415@nixpkgs.nixlore.dev>
In-Reply-To: <295363@nixpkgs.nixlore.dev>
References: <295363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295363#issuecomment-2611051415
X-GitHub-Login: radex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across the same (I think?) issue.

I believe this is due to this:

```
ls /nix/store/xxxxxxx-iptables-1.8.10/lib/xtables/ -l | grep -i mark
-r-xr-xr-x 1 root 350 70360 Jan  1  1970 libebt_mark_m.so
-r-xr-xr-x 1 root 350 70432 Jan  1  1970 libebt_mark.so
-r-xr-xr-x 1 root 350 71248 Jan  1  1970 libxt_CONNMARK.so
-r-xr-xr-x 1 root 350 70584 Jan  1  1970 libxt_connmark.so~nix~case~hack~1
-r-xr-xr-x 1 root 350 70160 Jan  1  1970 libxt_CONNSECMARK.so
-r-xr-xr-x 1 root 350 70896 Jan  1  1970 libxt_HMARK.so
-r-xr-xr-x 1 root 350 71696 Jan  1  1970 libxt_MARK.so
-r-xr-xr-x 1 root 350 70496 Jan  1  1970 libxt_mark.so~nix~case~hack~1
-r-xr-xr-x 1 root 350 70496 Jan  1  1970 libxt_SECMARK.so
```

notice `nix~case~hack`. There are two (differently cased) `libxt_mark` files. On nix darwin, a case-insensitive filesystem is used (hence `nix~case~hack`), but then this is copied/proxied to the VM, which does not recognize this workaround.

Using `virtualisation.useNixStoreImage = true;` on the VM fixes the issue
