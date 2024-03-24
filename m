From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Sun, 24 Mar 2024 17:26:58 +0000
Message-ID: <294641.rc1536867357@nixpkgs.nixlore.dev>
In-Reply-To: <294641.rc1536843273@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev> <294641.rc1536843273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#discussion_r1536867357
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sunshine.nix b/nixos/modules/services/networking/sunshine.nix

Good call -- leaving it out was a miss. I didn't mask it behind an option, but I used `mkDefault` -- if someone wants to disable `avahi` they can just `services.avahi.enable = false`. This behavior seems consistent with other modules that enable `avahi` (such as `shairport-sync`).
