From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Entire ente.io stack
Date: Mon, 08 Jul 2024 09:50:56 +0000
Message-ID: <292641.c2213556849@nixpkgs.nixlore.dev>
In-Reply-To: <292641@nixpkgs.nixlore.dev>
References: <292641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292641#issuecomment-2213556849
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


@surfaceflinger
> We probably can't be lazy and just package prebuilt AppImage because AFAIK museum host is configured build-time.

That is not true anymore. In the latest nightly version (>7.2) you can click the logo in the start screen 7 times and get a configuration form for the server to use. Same goes for the mobile apps (tap 7 times)

@tcarrio
>I ended up building [the Ente Photos Desktop client from the AppImage](https://github.com/tcarrio/nix-config/blob/2c43af72954603e93d42dfe5f48f396f6f9867f1/pkgs/ente.nix) since I'm newer to nixpkgs packaging and just need the app to run to start restoring my Google Takeout.

Where you able to upload photos? I have build a client with the appimage, but it fails due to FUSE not being able to mount:
```
fusermount: mount failed: Operation not permitted
open dir error: No such file or directory

    at genericNodeError (node:internal/errors:984:15)
    at wrappedFn (node:internal/errors:538:14)
    at ChildProcess.exithandler (node:child_process:422:12)
    at ChildProcess.emit (node:events:519:28)
    at maybeClose (node:internal/child_process:1105:16)
    at Socket.<anonymous> (node:internal/child_process:457:11)
    at Socket.emit (node:events:519:28)
    at Pipe.<anonymous> (node:net:338:12) {
  code: 127,
  killed: false,
  signal: null,
  cmd: "'/nix/store/g4ljly9rf7f0fr7nzkjc19fa96p2n5c5-ente-1.7.2-rc-extracted/resources/image-magick' -define 'jpeg:size=1440x1440' '/home/pinpox/code/github.com/pinpox/uni-luftfahrt/old-sim.jpg' -auto-orient -thumbnail 720x720 -unsharp '0x.5' -quality 70 '/tmp/ente/L3ENuC6xjv.jpeg'",
  stdout: '\n' +
    'Cannot mount AppImage, please check your FUSE setup.\n' +
    'You might still be able to extract the contents of this AppImage \n' +
    'if you run it with the --appimage-extract option. \n' +
    'See https://github.com/AppImage/AppImageKit/wiki/FUSE \n' +
    'for more information\n',
  stderr: 'fusermount: mount failed: Operation not permitted\n' +
    'open dir error: No such file or directory\n'
}
```
