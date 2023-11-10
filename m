From: "utkarshgupta137" <utkarshgupta137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/sudo: bring in line with release notes
Date: Fri, 10 Nov 2023 20:56:32 +0000
Message-ID: <262790.c1806420602@nixpkgs.nixlore.dev>
In-Reply-To: <262790@nixpkgs.nixlore.dev>
References: <262790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262790#issuecomment-1806420602
X-GitHub-Login: utkarshgupta137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another case where I didn't have previous generations available because I had to delete images to make space in `/boot` the last time (which is a separate issue):
- Start the instance
- SSH into an existing user
- do `ls -al /run/current-system/sw/bin/passwd` to figure out the nix store path for `passwd`
- Connect to Serial Console (you might've to enable it in EC2 dashboard)
- Reboot the instance using AWS UI
- In the serial console, you should see grub and have an option to edit the command using `e`
- Change the `init=...` to `init=/bin/sh` & press `Ctrl-x`
- Paste in the path of `passwd` you got in step 3 & reset the root password
- Exit the shell & reboot the box
- SSH into the box & do `su root`. Then you can do `nixos-rebuild`.
