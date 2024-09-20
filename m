From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sunshine: Missing amd and intel gpu encoding deps
Date: Fri, 20 Sep 2024 16:34:01 +0000
Message-ID: <343169.c2364105665@nixpkgs.nixlore.dev>
In-Reply-To: <343169@nixpkgs.nixlore.dev>
References: <343169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343169#issuecomment-2364105665
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, how can I test this with that commit? I don't believe rebuilding sunshine with a local version of nixpkgs will update the service and I don't want to rebuild everything to unstable.

log from my phone
```
Sep 20 11:22:59 Mythra systemd[2225]: Started Self-hosted game stream host for Moonlight.
Sep 20 11:22:59 Mythra sunshine[2717]: [port] -- [47989]
Sep 20 11:22:59 Mythra sunshine[2717]: [output_name] -- [1]
Sep 20 11:22:59 Mythra sunshine[2717]: [encoder] -- [amdvce]
Sep 20 11:22:59 Mythra sunshine[2717]: [controller] -- [true]
Sep 20 11:22:59 Mythra sunshine[2717]: [amd_usage] -- [ultralowlatency]
Sep 20 11:22:59 Mythra sunshine[2717]: [min_threads] -- [8]
Sep 20 11:22:59 Mythra sunshine[2717]: [amd_quality] -- [speed]
Sep 20 11:22:59 Mythra sunshine[2717]: [sunshine_name] -- [Mythra]
Sep 20 11:22:59 Mythra sunshine[2717]: [amd_coder] -- [cavlc]
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Sunshine version: 0.23.1
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Found display [wayland-0]
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Found interface: zxdg_output_manager_v1(31) version 3
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Found interface: wl_output(61) version 4
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Found interface: wl_output(62) version 4
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Warning: Missing Wayland wire for wlr-export-dmabuf
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: /dev/dri/card1 -> amdgpu
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: /dev/dri/card0 -> amdgpu
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Found display [wayland-0]
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Found display [wayland-0]
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Found interface: zxdg_output_manager_v1(31) version 3
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Found interface: wl_output(61) version 4
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Found interface: wl_output(62) version 4
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Resolution: 1920x1080
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Resolution: 1920x1080
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Offset: 0x0
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Logical size: 1920x1080
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Name: DP-1
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Found monitor: AUS VG278/16843009
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Offset: 1920x0
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Logical size: 1920x1080
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Name: HDMI-A-1
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Found monitor: ACR GN246HL/1668346451
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: -------- Start of KMS monitor list --------
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Monitor 1 is DP-1: AUS VG278/16843009
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Monitor 0 is HDMI-A-1: ACR GN246HL/1668346451
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: --------- End of KMS monitor list ---------
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Error: Couldn't find any working encoder matching [amdvce]
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: // Testing for available encoders, this may generate errors. You can safely ignore those errors. //
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Trying encoder [nvenc]
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Screencasting with KMS
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: /dev/dri/card1 -> amdgpu
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: /dev/dri/card0 -> amdgpu
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Error: Couldn't find monitor [1]
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: /dev/dri/card1 -> amdgpu
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: /dev/dri/card0 -> amdgpu
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Error: Couldn't find monitor [1]
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: System tray created
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: Screencasting with KMS
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: /dev/dri/card1 -> amdgpu
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: /dev/dri/card0 -> amdgpu
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Error: Couldn't find monitor [1]
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: /dev/dri/card1 -> amdgpu
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Info: /dev/dri/card0 -> amdgpu
Sep 20 11:22:59 Mythra sunshine[2717]: [2024:09:20:11:22:59]: Error: Couldn't find monitor [1]
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: Encoder [nvenc] failed
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: Trying encoder [vaapi]
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: Screencasting with KMS
Sep 20 11:23:00 Mythra sunshine[2717]: [2024:09:20:11:23:00]: Info: /dev/dri/card1 -> amdgpu
```
