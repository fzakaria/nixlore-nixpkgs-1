From: "blinry" <blinry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: update to git HEAD and fix build
Date: Sun, 08 Jun 2025 12:47:02 +0000
Message-ID: <414270.r2908457271@nixpkgs.nixlore.dev>
In-Reply-To: <414270@nixpkgs.nixlore.dev>
References: <414270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414270#pullrequestreview-2908457271
X-GitHub-Login: blinry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey @euank, thanks a lot for the PR! The flag to use system libraries is a neat improvement!

I noticed that, by using the SDL from nixpkgs, a whole bunch of dependencies is not required anymore. I think it's these:

```
libGL,
alsa-lib,
libICE,
libXi,
libXScrnSaver,
libXcursor,
libXinerama,
libXext,
libXxf86vm,
libXrandr,
libxkbcommon,
wayland,
wayland-protocols,
wayland-scanner,
dbus,
udev,
libdecor,
pipewire,
libpulseaudio,
```

We can also remove the `postFixup` entirely!

To enable all languages, I'd suggest setting `BUILD_WITH_ALL`, instead of the individual `BUILD_WITH_*` language flags.

And finally, let's update the comment explaining the required `fetchSubmodules`. Suggestion:

```
# TIC-80 vendors its dependencies as submodules. For the following dependencies,
# there are no (or no compatible) packages in nixpkgs yet, so we use the vendored
# ones as a fill-in: kubazip, wasm, squirrel, pocketpy, argparse, naett.
```
