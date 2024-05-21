From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/qemu-vm: add opengl hardware acceleration option
Date: Tue, 21 May 2024 06:40:30 +0000
Message-ID: <279009.c2121861200@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009#issuecomment-2121861200
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I checkout this PR, and run a test in interactive mode, qemu fails to start:

```
$ nix-build -A nixosTests.phosh.driverInteractive
$ ./result/bin/nixos-test-driver
[...]
>>> start_all()
start all VMs
phone: starting vm
mke2fs 1.47.0 (5-Feb-2023)
qemu: GtkGLArea console lacks DMABUF support.
qemu-kvm: ../src/dispatch_common.c:885: epoxy_get_proc_address: Assertion `0 && "Couldn't find current GLX or EGL context.\n"' failed.
```

I'm running this on Debian Testing, on Wayland, with an amdgpu card/driver.
```
$ echo $XDG_SESSION_TYPE 
wayland
$ lspci | grep -i VGA
61:00.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Lexa XT [Radeon PRO WX 3200] (rev 10)
$ dpkg -s xserver-xorg-video-amdgpu | grep Status
Status: install ok installed
```

I'll test this later on my NixOS machine. Maybe the nix provided Qemu is unable to find the EGL implementation on my Debian Testing machine. My graphics stack-fu is weak.
