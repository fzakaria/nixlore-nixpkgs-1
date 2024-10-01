From: "hwspeedy" <hwspeedy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: hardinfo 0.x -> 2.x (new upstream)
Date: Tue, 01 Oct 2024 20:33:27 +0000
Message-ID: <323355.c2387019557@nixpkgs.nixlore.dev>
In-Reply-To: <323355@nixpkgs.nixlore.dev>
References: <323355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323355#issuecomment-2387019557
X-GitHub-Login: hwspeedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @bjornfor,

Hardinfo2 - Released 2.1.17 today.

Can be build on NixOS with -DHARDINFO2_SERVICE=0 and -DHARDINFO2_LIBSOUP3=0

Choice libsoup 2.4 or 3 does not matter - it is all for support of the distro's choice. And Nix seams to like libsoup2.4.

**UPDATED build.sh (iperf3d->iperf)**
[build.sh.txt](https://github.com/user-attachments/files/17217505/build.sh.txt)
[default.nix.txt](https://github.com/user-attachments/files/17216055/default.nix.txt)
PS: Remove .txt from files and run ./build.sh

**Note: That I am installing the package dependencies in the build.sh batch file: (PLEASE FIXME)**
sysbench: is needed to run standard sysbench benchmarks.
udisks2: is needed to provide NVME++ informations.
dmi-decode: is needed to provide DMI informations.
mesa-utils: is needed to provide opengl and run standard sysbench benchmarks.
lsscsi: gives information about hard drives.
lm-sensors: is needed to provide sensors values.
xdg-utils: xdg_open is used to open your browser for bugs, homepage & links.
iperf3: iperf3 is used to benchmark internal network speed.
fwupd: fwupd is used to read and display information about firmware in system.
Service: Service loads SPD modules (at24/ee1004/spd5118) to display SPD info for your DIMMs memory. Show addresses for iomem+ioports.
xrandr/x11-xserver-utils: xrandr is used to read monitor setup
vulkan-tools: vulkaninfo is used to display vulcan information.

**TESTED OK**
