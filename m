From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-stage-1/plymouth: Password prompt takes a long time to appear
Date: Sun, 31 Mar 2024 10:16:07 +0000
Message-ID: <266804.c2028626834@nixpkgs.nixlore.dev>
In-Reply-To: <266804@nixpkgs.nixlore.dev>
References: <266804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266804#issuecomment-2028626834
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally found *something* about this. If I enable plymouth debug logging, I see this:

```
00:00:00.659 ../src/libply-splash-core/ply-device-manager.c:498:create_devi: found device /sys/devices/platform/simple-framebuffer.0/drm/card0
00:00:00.659 ../src/libply-splash-core/ply-device-manager.c:505:create_devi: device is initialized
00:00:00.660 ../src/libply-splash-core/ply-device-manager.c:509:create_devi: found node /dev/dri/card0
00:00:00.660 ../src/libply-splash-core/ply-device-manager.c:396:create_devi: device subsystem is drm
00:00:00.661 ../src/libply-splash-core/ply-device-manager.c:400:create_devi: ignoring since we only handle SimpleDRM devices after timeout
```

And then 8 seconds later,

```
00:00:08.663 ../src/libply-splash-core/ply-device-manager.c:1237:create_dev: Timeout elapsed, looking for devices from udev
```

and the splash shows up.

So whatever this "SimpleDRM" thing is, plymouth doesn't like it.

EDIT: Looks like we can tweak this in the `DeviceTimeout` setting in `plymouthd.conf`, and you can use a `plymouth.use-simpledrm` kernel param to disable this behavior entirely.
