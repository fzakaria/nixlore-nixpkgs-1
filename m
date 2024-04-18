From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Thu, 18 Apr 2024 09:46:42 +0000
Message-ID: <279789.c2063467041@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2063467041
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 thanks for taking interest in it, I'm currently working on a separate script for doing the runtime configuration and would LOVE to merge after I got it to work.

Yesterday I updated nixos-unstable in my configs + swapped Radeon RX550 to Pro W6600 and the current script stopped working completely because kernel/`amdgpu` started doing additional wild stuff like trying to load it multiple times and turning off the display after failing to load EDID even though it was force enabled:
```
[   25.456331] snd_hda_intel 0000:0c:00.1: bound 0000:0c:00.0 (ops amdgpu_dm_audio_component_bind_ops [amdgpu])
[   25.770685] [drm] forcing DP-4 connector on
[   25.881959] amdgpu 0000:0c:00.0: [drm] *ERROR* [CONNECTOR:122:DP-4] Requesting EDID firmware "edid/PG278Q_120.bin" failed (err=-22)
[   25.890385] [drm:detect_link_and_local_sink [amdgpu]] *ERROR* No EDID read.
[   25.939326] [drm] kiq ring mec 2 pipe 1 q 0
[   25.944541] [drm] VCN decode and encode initialized successfully(under DPG Mode).
--
[   25.971560] amdgpu 0000:0c:00.0: amdgpu: ring jpeg_dec uses VM inv eng 5 on hub 8
[   25.973019] [drm] Initialized amdgpu 3.54.0 20150101 for 0000:0c:00.0 on minor 1
[   25.980115] amdgpu 0000:0c:00.0: [drm] *ERROR* [CONNECTOR:122:DP-4] Requesting EDID firmware "edid/PG278Q_120.bin" failed (err=-22)
[   25.980123] [drm:amdgpu_dm_connector_mode_valid [amdgpu]] *ERROR* No EDID firmware found on connector: DP-4 ,forcing to OFF!
[   25.983103] fbcon: amdgpudrmfb (fb0) is primary device
[   25.983269] [drm] DSC precompute is not needed.
--
[   37.626741] hid-generic 0003:1050:0407.000E: input,hidraw8: USB HID v1.10 Keyboard [Yubico YubiKey OTP+FIDO+CCID] on usb-0000:07:00.1-4.3/input0
[ 1485.826017] logitech-hidpp-device 0003:046D:406D.000A: HID++ 4.5 device connected.
[ 2093.540565] amdgpu 0000:0c:00.0: [drm] *ERROR* [CONNECTOR:122:DP-4] Requesting EDID firmware "edid/PG278Q_120.bin" failed (err=-22)
[ 2093.548974] [drm:detect_link_and_local_sink [amdgpu]] *ERROR* No EDID read.
[ 2093.831415] amdgpu 0000:0c:00.0: [drm] *ERROR* [CONNECTOR:122:DP-4] Requesting EDID firmware "edid/PG278Q_120.bin" failed (err=-22)
[ 2093.831421] [drm:amdgpu_dm_connector_mode_valid [amdgpu]] *ERROR* No EDID firmware found on connector: DP-4 ,forcing to OFF!
[ 2093.844356] nvme 0000:01:00.0: VPD access failed.  This is likely a firmware bug on this device.  Contact the card vendor for a firmware update
[ 2094.288519] [drm:detect_link_and_local_sink [amdgpu]] *ERROR* No EDID read.
[ 2205.443882] usb 5-3: USB disconnect, device number 3
[ 2205.443890] usb 5-3.2: USB disconnect, device number 5
```

Needed to add a few additional guards against it and thought it'll be easier to develop it in my own repo then upstream it.
