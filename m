From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpu-screen-recorder: fails to record
Date: Fri, 18 Oct 2024 23:37:59 +0000
Message-ID: <349648.c2423374207@nixpkgs.nixlore.dev>
In-Reply-To: <349648@nixpkgs.nixlore.dev>
References: <349648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349648#issuecomment-2423374207
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this to the postInstall does allow recording to happen again.

``` nix
    makeWrapper "$out/bin/.wrapped/gsr-kms-server" "$out/bin/gsr-kms-server" \
      --prefix LD_LIBRARY_PATH : "${
        lib.makeLibraryPath [
          libglvnd
          addDriverRunpath.driverLink
        ]
      }" \
      --prefix PATH : "${wrapperDir}" \
      --suffix PATH : "$out/bin"
```

But I am still seeing an issue with `gpu-screen-recorder` not being on the path by default. (I'm assuming something in the module needs to change). The sys_admin cap isn't applying now as well. Maybe it can't be wrapped?

```
┌───────────────────>
│keenan in ~
❄️ zsh ›
└─>gpu-screen-recorder -w DP-1 -c mkv -q ultra -f 60 -fm cfr -k av1 -ac opus -r 90 -v no -a DAC/alsa_output.usb-Schiit_Audio_Schiit_Modi_-00.analog-stereo.monitor -a Game/Game.monitor -a mono-microphone -a Voice/Voice.monitor -a Music/Music.monitor -o /home/keenan/Videos
amdgpu: amdgpu_cs_ctx_create2 failed. (-13)
gsr info: gsr_kms_client_init: setting up connection to /nix/store/h23zhb5wr4imzkn1myk7178sk3pah4q0-gpu-screen-recorder-4.2.1/bin/.wrapped/gsr-kms-server
gsr info: gsr_kms_client_init: gsr-kms-server is missing sys_admin cap and will require root authentication. To bypass this automatically, run: sudo setcap cap_sys_admin+ep '/nix/store/h23zhb5wr4imzkn1myk7178sk3pah4q0-gpu-screen-recorder-4.2.1/bin/.wrapped/gsr-kms-server'
gsr info: gsr_kms_client_init: waiting for server to connect
kms server info: connecting to the client
gsr info: gsr_kms_client_init: server connected
gsr info: replacing file-backed unix domain socket with socketpair
kms server info: connected to the client
gsr info: using socketpair
[av1_vaapi @ 0x365b9f40] ignoring invalid SAR: 0/0
```
