From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syslinux: Use Nixpkgs' gnu-efi
Date: Tue, 04 Jun 2024 01:01:18 +0000
Message-ID: <317030.c2146373556@nixpkgs.nixlore.dev>
In-Reply-To: <317030@nixpkgs.nixlore.dev>
References: <317030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317030#issuecomment-2146373556
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks great to me, I can't really judge how risky it is to use a different version of gnu-efi than is referenced by the syslinux submodule...

The main risk would be that it stops building with it due to backwards-incompatible changes.

Technically the added patch works around a backwards-incompatible change, but *barely* so. (A feature was split off out into its own header.)

If it causes issues down the line, I believe it should be fine to disable building the EFI outputs entirely. Anyways they are not used within Nixpkgs nor NixOS. To do so would be relatively simple, removing the references to `gnu-efi`, and then removing the EFI targets.

I actually hesitated and almost went with just removing the EFI outputs.
