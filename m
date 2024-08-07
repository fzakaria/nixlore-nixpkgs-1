From: "nakato" <nakato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rkbin: Update license to unfreeRedistributableFirmware
Date: Wed, 07 Aug 2024 06:03:11 +0000
Message-ID: <332871.c2272682702@nixpkgs.nixlore.dev>
In-Reply-To: <332871@nixpkgs.nixlore.dev>
References: <332871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332871#issuecomment-2272682702
X-GitHub-Login: nakato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **I am not a lawyer** but this reads as, "_As long as you don't reverse engineer and remove any copyrights, feel free to distribute it_." I need an actual second opinion.

I referenced raspberrypifw to determine why it doesn't require impure/unfree to build when included and its license is more strict than rockchips. Ref: Raspberry Pi [LICENCE.broadcom](https://github.com/raspberrypi/firmware/blob/master/boot/LICENCE.broadcom).

There are also have some uses of rkbin via *unfreeRedistributableFirmware* currently.
 https://github.com/NixOS/nixpkgs/blob/fedebce6732443f184a39a9536588feb46978206/pkgs/misc/uboot/default.nix#L280-L291


A more conservative approach to rkbin would have made since before Jul 26, 2023 as Rockchip did not provide a license with the blobs before that date, which made any disk image targeting rockchip with their blobs a bit of a grey area.

> For good measure, can you modify the `installPhase` to copy the `LICENSE` to `$out/doc/LICENSE`?

Good idea, especially with all the blobs added.

> That way, we're not circumventing any license inclusion clause (if any is implied).
