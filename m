From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-disk-image.nix: fix systemd-boot-builder clobbering /homeless-shelter
Date: Fri, 01 Mar 2024 12:06:04 +0000
Message-ID: <292561.c1973071186@nixpkgs.nixlore.dev>
In-Reply-To: <292561@nixpkgs.nixlore.dev>
References: <292561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292561#issuecomment-1973071186
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe an alternative fix:

Replace the `nix-env --list-generations` call in `systemd-boot-builder.py` with a `ls /nix/var/nix/profiles/system` call?
