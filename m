From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Fri, 21 Jun 2024 14:36:36 +0000
Message-ID: <318647.c2182878407@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2182878407
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would be the easiest for you? I was thinking about having a `nexusmods-app.desktop` and `nexusmods-app-nxm.desktop` file inside the repo itself, containing everything except the `Path` value.

I think that'd probably work for us.

IDK about other distros, but for our purposes it should be fine to just have templates we can modify with `sed`.

We'd probably do something like this:

```shell
# Nix's string interpolation will replace ${lib.getExe nexusmods-app} with something like
# /nix/store/zcpv3243hwcyg9q8dv2h84sbivfxnq42-nexusmods-app-0.5.2/bin/NexusMods.App
sed -e 's/^Exec=[^ ]\+/Exec=${lib.getExe nexusmods-app}/'
```

----

> `Exec` could either be a full path or just the file name. We can't use a static full path, and if you just have a file name, then the executable has to be inside `$PATH`, as detailed by the [specs](https://specifications.freedesktop.org/desktop-entry-spec/desktop-entry-spec-latest.html#exec-variables).

I think some distros like to specify an "install prefix" that build scripts should remove from any absolute paths, though it's been a while since I messed with other distro's packaging systems.

I think practically speaking, the binary would likely be on the PATH whenever a .desktop file is being used to run it, however I think we'd still rather inject the absolute nix-store path into the files to avoid any weird edge-cases.

Incidentally, the `associate-nxm` command seems to be doing what we'd expect (at least on systems where we don't get the gio error). It correctly uses the absolute path, meaning it'd still work if someone ran the app ephemerally (without installing persistently to PATH etc), at least until the build gets gc'd from the nix store.

I haven't fully thought through whether we'd prefer to use this runtime mimetype association or to install that statically at build time :thinking:
