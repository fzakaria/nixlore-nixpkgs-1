From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wyoming.faster-whisper NixOS Module CUDA acceleration not working.
Date: Fri, 03 Nov 2023 20:59:23 +0000
Message-ID: <264209.c1793093925@nixpkgs.nixlore.dev>
In-Reply-To: <264209@nixpkgs.nixlore.dev>
References: <264209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264209#issuecomment-1793093925
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Just a reminder, the following devices are available at /dev/:

Did you also check which `libcuda.so` is in `/run/opengl-driver/lib`?

> Failed to initialize NVML: Driver/library version mismatch

There are two things you need to maintain: 1) your driver should be newer than the cuda libraries used to build your program, 2) your `libcuda.so` should come from the same (version of) `nvidia_x11` package as the kernel modules (in other words, currently you have to reboot if you update your nixos and get a newer `libcuda.so` - the new kernel module is only loaded on the next boot)
