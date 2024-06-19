From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Wed, 19 Jun 2024 15:04:08 +0000
Message-ID: <307068.c2178929770@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2178929770
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The simplest albeit hacky fix I can think of to get scripted initrd working again is to add

`-e ${pkgs.kmod}`

here: https://github.com/NixOS/nixpkgs/blob/0ed51f7f33bcc4cfcb00ecc501da6fbd57c8f686/nixos/modules/system/boot/stage-1.nix#L193

so that the ref doesn't get nuked. 
/
It doesn't generically solve the problem but maybe it's good enough for now to get things working again?
