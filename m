From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Towards unified image builders
Date: Mon, 30 Sep 2024 17:08:10 +0000
Message-ID: <324817.c2383736996@nixpkgs.nixlore.dev>
In-Reply-To: <324817@nixpkgs.nixlore.dev>
References: <324817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324817#issuecomment-2383736996
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No MBR/hybrid MBR support means we can't use repart generated images on older SBCs that do not support booting from GPT, like the Raspberry Pi 02w and 3B+, without [additional post-processing](https://github.com/Electrostasy/dots/blob/978d1fb0e8e64bc10ac1e21f154682837a66e4b0/hosts/deimos/image.nix#L84-L91). As far as I can tell it's on the [TODO](https://github.com/systemd/systemd/blob/26e6986527fe553edf35a442a520deb10c45a155/TODO#L2421-L2426).

Hybrid support shouldn't be too hard I think? It's a matter of creating a grub partition 

https://github.com/systemd/mkosi/blob/main/mkosi/__init__.py#L2993

And then we need to install grub in the MBR in the final image (Could e.g. be done using a `runInLinuxVM`)
