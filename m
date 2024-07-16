From: "k3d3" <k3d3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: 2.0.0 -> 2.1.1
Date: Tue, 16 Jul 2024 14:03:46 +0000
Message-ID: <324086.c2230979741@nixpkgs.nixlore.dev>
In-Reply-To: <324086@nixpkgs.nixlore.dev>
References: <324086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324086#issuecomment-2230979741
X-GitHub-Login: k3d3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It started crashing for me too, on nixos-unstable. Was working fine before, I can even start it but about 10 seconds into using it it crashes with only `Segmentation Fault` printed to the terminal. @oddlama how did you try to debug with gdb?
> 
> EDIT:
> 
> So I guess something to do with webkitgtk2?

Yep, webkit2 is broken, and the cause is the device tab. My workaround is to set the Device UI value in the printer settings to 127.0.0.1:

![image](https://github.com/user-attachments/assets/95717aa8-cc77-4bde-8614-8d3bdec02deb)

If you can't access that dialog because it crashes too quickly, it can be set in the `~/.config/OrcaSlicer/user/default/machine/(printer name)` directly:

![image](https://github.com/user-attachments/assets/cc474371-c8f1-4235-a8fc-4b7cc1a5b7ca)

Obviously this isn't a solution to the problem, but hopefully it's a helpful workaround.

(as a side note, 192.168.999.999 isn't my printer's real address, in case it needs to be said)
