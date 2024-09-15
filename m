From: "SpiderUnderUrBed" <SpiderUnderUrBed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenGL GLX extension not supported by display (Steam does not launch) (gpu issues)
Date: Sun, 15 Sep 2024 00:07:49 +0000
Message-ID: <340397.c2351235416@nixpkgs.nixlore.dev>
In-Reply-To: <340397@nixpkgs.nixlore.dev>
References: <340397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340397#issuecomment-2351235416
X-GitHub-Login: SpiderUnderUrBed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 there is a issue where a secondary display only works on another user and not my primary user, my primary user causes the display connection to flicker or more recently it just ignores the display (On wayland) and x11 does not work at all, im interested in getting wayland working. After alot of troubleshooting, and running a script on a bare tty to start KDE directly, i get this error. I dont get this error on my newly created user:

```
[spiderunderurbed@daspidercave:~]$ cat kwin.log
No backend specified, automatically choosing drm
Accepting client connections on sockets: QList("wayland-0")
"applications.menu" not found in QList("/etc/profiles/per-user/spiderunderurbed/etc/xdg/menus", "/run/current-system/sw/etc/xdg/menus")
"applications.menu" not found in QList("/etc/profiles/per-user/spiderunderurbed/etc/xdg/menus", "/run/current-system/sw/etc/xdg/menus")
kwin_wayland: ../src/dispatch_common.c:885: epoxy_get_proc_address: Assertion \0 && "Couldn't find current GLX or EGL context.\n"' failed.`
```

Here is the script:
```
unset DISPLAY
export XDG_RUNTIME_DIR=/run/user/$(id -u)
#unset DISPLAY

/nix/store/f03ripcsq7lkgwmngv6akbivbzbsi22b-kwin-6.1.5/bin/kwin_wayland --no-global-shortcuts --no-kactivities --no-lockscreen --locale1 > /home/spiderunderurbed/kwin.l
og 2>&1

```
I am thinking its some old dependency, mesa related or driver related issue but its due to no fault of any system-wide configuration if its affecting a specific user, etc/profiles/per-user/spiderunderurbed/, there is only this for spiderunderurbed, there is no profile for my other user, called jellyfin. I tried renaming it so it would create a new profile, it didnt make a new profile, i mean upon boot. but it didnt fix my issue. there is also a profile in /etc/static.

Any ideas on how to fix it?
