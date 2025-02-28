From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/grub: generate BLS entries"
Date: Fri, 28 Feb 2025 20:14:13 +0000
Message-ID: <385879.c2691470929@nixpkgs.nixlore.dev>
In-Reply-To: <385879@nixpkgs.nixlore.dev>
References: <385879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385879#issuecomment-2691470929
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not re-using the same generator for all BLS entries generation has led to accidentally having diverging implementations.

I unfortunately don't see this as an option: the systemd-boot script is in python, grub one is in perl and someone is attempting to rewrite it in rust. The implementations would probably differ anyway since GRUB can be both EFI or not.

>  The added BLS entries will be shown in the BLS entries menu, which may not be desirable when specifically configuring NixOS for GRUB usage.

Why not? Isn't that the point of these entries?
