From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: Expose the unpatched kernel
Date: Wed, 24 Apr 2024 20:51:04 +0000
Message-ID: <299736.r2020918611@nixpkgs.nixlore.dev>
In-Reply-To: <299736@nixpkgs.nixlore.dev>
References: <299736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299736#pullrequestreview-2020918611
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a fan of this because it means that `pkgs.linuxPackages` will have different attributes depending on whether you get it within NixOS vs just Nixpkgs.

Also, if a `nixpkgs.overlays` entry changes the kernel version, `pkgs.linuxPackages.kernelVersion` might not be accurate anymore since it uses `super` (it might work but it depends on the order of overlays applied).

Because of that I don't feel comfortable merging this myself (I'm not gonna stop others from doing that though) and would rather have a more proper solution like https://github.com/NixOS/nixpkgs/pull/302905.
