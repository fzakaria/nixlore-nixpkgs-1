From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hddfancontrol: loosen pwmPaths and disks types to str, nixos/hddtemp: allow command substitution for drives
Date: Thu, 03 Jul 2025 16:37:36 +0000
Message-ID: <421862.c3032896981@nixpkgs.nixlore.dev>
In-Reply-To: <421862@nixpkgs.nixlore.dev>
References: <421862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421862#issuecomment-3032896981
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have modified the start script for `hddtemp` to handle command substitutions of drives. I have just tested it on my homelab system and it is working with a mix or regular paths and command substituted ones, see;

```nix
hardware.sensor.hddtemp.drives = lib.mkForce [
  "/dev/sda"
  "/dev/disk/by-id/ata-WDC_WDS100T1R0A-68A4W0_25143R801025"
  "`find /dev/disk/by-id -name \"scsi*\" -and -not -name \"*-part*\" -printf \"%p \"`"
  ];

```
![image](https://github.com/user-attachments/assets/dd3b7e42-a667-4537-9663-9072d920b79c)

Also working with multiple command substitutions for drives as may happen when used in conjunction with hddfancontrol;
![image](https://github.com/user-attachments/assets/63380744-bfbf-4f9d-b144-074a2c0a232d)
![image](https://github.com/user-attachments/assets/cfea00a2-a8f1-4786-bb45-8206d2442773)



ping to @peterhoeg as the maintainer for the hddtemp module
