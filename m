From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressFirmwareXz: never compress lib/firmware/edid
Date: Tue, 09 Jan 2024 13:41:40 +0000
Message-ID: <279828.c1883070918@nixpkgs.nixlore.dev>
In-Reply-To: <279828@nixpkgs.nixlore.dev>
References: <279828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279828#issuecomment-1883070918
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change should be fine, as EDID files are a static 256 bytes in size. So skipping compressing edid files should not increase initrd size.

Further, the current recommendation is to add `{compressFirmware = false;}` to all EDID binaries, since EDID loading happens directly, compressing it with `.xz` breaks it.
