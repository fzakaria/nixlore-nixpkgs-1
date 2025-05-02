From: "JackPala" <JackPala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: no hardware acceleration for nvidia
Date: Fri, 02 May 2025 20:26:05 +0000
Message-ID: <401907.c2848058075@nixpkgs.nixlore.dev>
In-Reply-To: <401907@nixpkgs.nixlore.dev>
References: <401907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401907#issuecomment-2848058075
X-GitHub-Login: JackPala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Can't confirm. Hardware acceleration working for me at least. GL implentation: `(gl=egl-angle,angle=opengl)` Brave 135.0.7. Linux kernel 6.14.4, nvidia 575.51.02. `--use-gl=egl` will break hardware acceleration. I'm not sure if this is NixOS issue, or `use-gl=egl` just not working with nvidia atm. `--enable-features=Vulkan,VulkanFromANGLE,DefaultANGLEVulkan` also not working with wayland + it will break video player from my testing.
> > 
> > 
> > Do you have a working nix brave config you could share? [@VeilSilence](https://github.com/VeilSilence) I have tried multiple combinations and have not had such luck
> 
> My brave config contain only extensions and few flags for vaapi acceleration. What is more important in this case is your nvidia config. Add `hardware.nvidia.powerManagement = enable`. After that, try to install newer kernel and then try to launch brave like that: `brave --use-gl=angle --use-angle=gl --enable-features=AcceleratedVideoEncoder,AcceleratedVideoDecodeLinuxGL,VaapiOnNvidiaGPUs --ignore-gpu-blocklist --disable-gpu-driver-bug-workaround`

Doing this, and simplifying the nvidia config to match the wiki did not seem to fix it, as it still yields the same errors in the brave://gpu page

Chromium has been doing hardware acceleration without issue which points to this being an issue with the brave package implementation itself, perhaps the fix may be that new PR @buckley310 but I am not sure how to apply it on my machine
