From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/qemu-vm: add opengl hardware acceleration option
Date: Mon, 08 Jan 2024 18:40:02 +0000
Message-ID: <279009.c1881627995@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009#issuecomment-1881627995
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with `glxgears` and it's working all right, the are a few problems, though:

1. If you resize the qemu window the video output gets stretched out, without maintaing the aspect ratio, even if "zoom to fit" is disabled. This is pretty ugly.

2. If the resolution is larger than the initial window size you get either a completely black window and the output is not properly refreshed.

4. If you use SPICE[^1] you get a confusing "OpenGL is not supported by the display" and qemu refuses to start.


Given that the xserver module enables `hardware.opengl.enable`, VirGL will be pretty much always enabled. I don't think it's ok with those issues.

[^1]: Try adding
      ```
        services.spice-vdagentd.enable = true;

        virtualisation.qemu.options = [
          "-vga qxl"
          "-spice port=5924,disable-ticketing=on"
          "-device virtio-serial"
          "-chardev spicevmc,id=vdagent,debug=0,name=vdagent"
          "-device virtserialport,chardev=vdagent,name=com.redhat.spice.0"
        ];
      ```
      and connecting with `nix-shell -p spice-gtk --run 'spicy -p 5924'`
