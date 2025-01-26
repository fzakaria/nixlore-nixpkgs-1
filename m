From: "ftsimas" <ftsimas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: itgmania: Segmentation fault - address not mapped at 0x000000000000001c
Date: Sun, 26 Jan 2025 10:11:25 +0000
Message-ID: <376806.c2614310049@nixpkgs.nixlore.dev>
In-Reply-To: <376806@nixpkgs.nixlore.dev>
References: <376806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376806#issuecomment-2614310049
X-GitHub-Login: ftsimas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @dseomn,

use [nixGL](https://github.com/nix-community/nixGL) to ensure compatibility of nix GUI applications with non-NixOS systems.

You should have ITGmania up & running by doing:
```bash
$ nix-channel --add https://github.com/nix-community/nixGL/archive/main.tar.gz nixgl && nix-channel --update
$ nix-env -iA nixgl.auto.nixGLDefault nixpkgs.itgmania
$ nixGL itgmania
```

Result:  
![Image](https://github.com/user-attachments/assets/60f114e8-040d-489a-93ef-82e8b23445a2)

Make sure to close the [upstream issue](https://github.com/itgmania/itgmania/issues/599), and feel free to open a new one on this repo if another issue occurs.
