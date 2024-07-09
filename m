From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Second monitor stops working after nvidia update
Date: Tue, 09 Jul 2024 04:43:30 +0000
Message-ID: <324252.c2216502507@nixpkgs.nixlore.dev>
In-Reply-To: <324252@nixpkgs.nixlore.dev>
References: <324252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324252#issuecomment-2216502507
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * What is the output of `ls -la /sys/class/drm`, this should list all outputs known by the drm subsystem.
>
>     * Also `xrandr --query`  to see what your XServer knows about.
>
>     * And finally `journalctl -b --grep "NVRM"` for logging from the kernel module.

@Kiskae

Output of the commands
```console
~ ❯ command ls -la /sys/class/drm
total 0
drwxr-xr-x  2 root root    0 Jul  9 06:39 .
drwxr-xr-x 58 root root    0 Jul  9 06:39 ..
lrwxrwxrwx  1 root root    0 Jul  9 06:38 card0 -> ../../devices/pci0000:00/0000:00:01.0/0000:01:00.0/simple-framebuffer.0/drm/card0
lrwxrwxrwx  1 root root    0 Jul  9 06:38 card0-Unknown-1 -> ../../devices/pci0000:00/0000:00:01.0/0000:01:00.0/simple-framebuffer.0/drm/card0/card0-Unknown-1
lrwxrwxrwx  1 root root    0 Jul  9 06:38 card1 -> ../../devices/pci0000:00/0000:00:02.0/drm/card1
lrwxrwxrwx  1 root root    0 Jul  9 06:38 card1-DP-1 -> ../../devices/pci0000:00/0000:00:02.0/drm/card1/card1-DP-1
lrwxrwxrwx  1 root root    0 Jul  9 06:38 card1-HDMI-A-1 -> ../../devices/pci0000:00/0000:00:02.0/drm/card1/card1-HDMI-A-1
lrwxrwxrwx  1 root root    0 Jul  9 06:38 card1-HDMI-A-2 -> ../../devices/pci0000:00/0000:00:02.0/drm/card1/card1-HDMI-A-2
lrwxrwxrwx  1 root root    0 Jul  9 06:38 card1-HDMI-A-3 -> ../../devices/pci0000:00/0000:00:02.0/drm/card1/card1-HDMI-A-3
lrwxrwxrwx  1 root root    0 Jul  9 06:38 card2 -> ../../devices/pci0000:00/0000:00:01.0/0000:01:00.0/drm/card2
lrwxrwxrwx  1 root root    0 Jul  9 06:38 renderD128 -> ../../devices/pci0000:00/0000:00:02.0/drm/renderD128
lrwxrwxrwx  1 root root    0 Jul  9 06:38 renderD129 -> ../../devices/pci0000:00/0000:00:01.0/0000:01:00.0/drm/renderD129
-r--r--r--  1 root root 4096 Jul  9 06:39 version
~ ❯ xrandr --query               
Screen 0: minimum 8 x 8, current 5120 x 1080, maximum 32767 x 32767
DVI-D-0 connected primary 1920x1080+0+0 (normal left inverted right x axis y axis) 531mm x 299mm
   1920x1080     60.00*+  59.94    50.00  
   1680x1050     59.95  
   1600x900      60.00  
   1440x900      59.89  
   1280x1024     75.02    60.02  
   1280x800      59.81  
   1280x720      60.00    59.94    50.00  
   1152x864      75.00  
   1024x768      75.03    70.07    60.00  
   800x600       75.00    72.19    60.32    56.25  
   720x576       50.00  
   720x480       59.94  
   640x480       75.00    72.81    59.94  
HDMI-0 connected 1920x1080+1920+0 (normal left inverted right x axis y axis) 531mm x 299mm
   1920x1080     60.00*+  59.94    50.00  
   1680x1050     59.95  
   1600x900      60.00  
   1440x900      59.89  
   1280x1024     75.02    60.02  
   1280x800      59.81  
   1280x720      60.00    59.94    50.00  
   1152x864      75.00  
   1024x768      75.03    70.07    60.00  
   800x600       75.00    72.19    60.32    56.25  
   720x576       50.00  
   720x480       59.94  
   640x480       75.00    72.81    59.94  
DP-0 connected 1280x1024+3840+0 (normal left inverted right x axis y axis) 376mm x 301mm
   1280x1024     60.02*+  75.02  
   1280x960      60.00  
   1280x800      74.93    59.81  
   1152x864      75.00  
   1024x768      75.03    70.07    60.00  
   800x600       75.00    72.19    60.32    56.25  
   640x480       75.00    72.81    59.94  
DP-1 disconnected (normal left inverted right x axis y axis)
~ ❯ journalctl -b --grep "NVRM"  
Jul 09 06:38:52 geppc kernel: NVRM: loading NVIDIA UNIX x86_64 Kernel Module  555.58.02  Tue Jun 25 01:39:15 UTC 2024
```
Monitors HDMI-0 and DP-0 work fine, no signal on DVI-D-0.
