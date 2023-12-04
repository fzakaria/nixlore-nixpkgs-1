From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 5.264.1 -> 6.338.1
Date: Mon, 04 Dec 2023 11:50:40 +0000
Message-ID: <269415.c1838475019@nixpkgs.nixlore.dev>
In-Reply-To: <269415@nixpkgs.nixlore.dev>
References: <269415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269415#issuecomment-1838475019
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built mesa.drivers from the same revision of Nixpkgs and then tried this:

```
VK_DRIVER_FILES=./mesa-drivers/share/vulkan/icd.d/radeon_icd.x86_64.json ffmpeg -init_hw_device vulkan -i ~/Recordings/TMNF/test\ recording.mkv -vf hwupload,libplacebo=w=1440:h=1440:upscaler=ewa_lanczos:downscaler=mitchell:format=yuv420p,hwdownload,format=yuv420p -c:v libx264 -c:a copy -y /tmp/output.mkv
```

But I get this error:

```
[libplacebo @ 0x34c7f00] Missing device feature: hostQueryReset
[libplacebo @ 0x34c7f00] Imported Vulkan device was not created with all required features!
[libplacebo @ 0x34c7f00] Failed importing vulkan device
[libplacebo @ 0x34c7f00] Failed importing vulkan device to libplacebo!
Error while filtering: Generic error in an external library
Failed to inject frame into filter network: Generic error in an external library
Error while processing the decoded data for stream #0:0
Conversion failed!
```

My device is a 6800XT, so it certainly has that feature and vulkaninfo confirms that.

Running the same command in my regular environment with unstable's ffmpeg works.

I might be missing something in the VK loading though.
