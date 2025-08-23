From: "kylemanna" <kylemanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Sat, 23 Aug 2025 00:30:28 +0000
Message-ID: <383225.c3216007820@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-3216007820
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still not sure how to get into a broken state, because as long as the state dir is owned by a UID in the dynamic range, it seems happy to use it as is, and it uses that UID for the dynamic user.

When I installed the package this week on 25.05, the directory showed up with permissions `nobody(uid=65534)`/`nogroup(gid=65534)`, but the executable was running as a `DynamicUser`  with `uid=62314` and `gid=62314`.  As a result the process couldn't create files, same as log entry in the original post.

I think it's nearly _impossible_ for anyone to have a configuration out their that works without hacking the service file or mucking with permissions.

AFAICT, this PR preserves the impossible and doesn't fix my system, since I still need to override the service file to properly fix the private state directory because I'm not bumping my `stateVersion` to activate the fix in this PR.  


Context on my system:
```
$ userdbctl | rg -e technitium -e nobody
   NAME                           DISPOSITION        UID   GID REALNAME                             HOME           SHELL
   technitium-dns-server          dynamic          62314 62314 Dynamic User                         /              /nix/store/n62mgg237zbs6hr3v712qqpl5h15ahqr-util-linux-minimal-2.41.1-login/bin/nologin
   nobody                         intrinsic        65534 65534 Unprivileged account (don't use!)    /var/empty     /run/current-system/sw/bin/nologin
```
