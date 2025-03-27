From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Thu, 27 Mar 2025 09:04:39 +0000
Message-ID: <374753.c2757256718@nixpkgs.nixlore.dev>
In-Reply-To: <374753@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#issuecomment-2757256718
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And then a final nitpicky point I want to get rid of: The entire thing has nothing to do with EFI, but the attrset `efiSystemsBuild` is there and was moved from the original `grub2_pvgrub_image`.

I did a brief archaeology, it looks like [it's there when being created](https://github.com/NixOS/nixpkgs/commit/55208cc2e18bf40a76e6c9ae7c16108d80fed666), and maybe was derived from the main package of GRUB [for reuse purposes](https://github.com/NixOS/nixpkgs/blob/d02d88f8de5b882ccdde0465d8fa2db3aa1169f7/pkgs/tools/misc/grub/default.nix#L158-L159).

Changed to avoid further confusion.
