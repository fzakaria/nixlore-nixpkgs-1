From: "d-vogel" <d-vogel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Sun, 26 Jan 2025 21:59:25 +0000
Message-ID: <355116.c2614607222@nixpkgs.nixlore.dev>
In-Reply-To: <355116@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#issuecomment-2614607222
X-GitHub-Login: d-vogel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all, I'm giving NixOS a try for my new work computer and 3DSlicer is an absolute need (use it every day). It's my first days with NixOS so I'm not able to suggest solutions yet. 

I've added the package as overlay follwing [the last option of this comment](https://discourse.nixos.org/t/what-shall-i-do-if-i-want-to-add-a-package-but-do-not-want-to-touch-nixpkgs-tree/8847/2).
There are a few functional issues I can report:
- indeed, the name is odd. But this has already been reported.
- there is no icon for the desktop file, I usually use `wget https://raw.githubusercontent.com/Slicer/Slicer/refs/heads/main/Docs/_static/images/3D-Slicer-Mark.svg -O /opt/slicer/3D-Slicer-Mark.svg` to add it.
- The desktop file generated is broken, `exec` should be `SlicerApp-real` , then starting from the desktop file (via krunner, plasma6) works fine, but from the terminal by starting `SlicerApp-Real` core dumps.
- Lastly it's impossible to install extensions due to permission issues it tries to create `/nix/store/w14kyssg4c6pw4r2y8jdalx1a2bdxkmg-Slicer3D-5.6.2/slicer.org/Extensions-32448` this is intentional upstream: the slicer devs advise to install slicer as a user (ie on windows in the userprofile) thus the user has rw access and can write in the extensions directory. The workaround is to change the permissions; I added `mkdir -p $out/slicer.org/Extensions-32448;
    chmod 777 -R $out/slicer.org` in the install phase, this has solved the permission problem (the error does not appear in journalctl upon staring slicer).
- unfortunately starting the extension manager still coredumps (something related with QTWebkit...)
- I've tried updating to 5.8.0 (current stable) and the status is the same.
