From: "noah-thor" <noah-thor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add rememberLastChoice option.
Date: Wed, 12 Mar 2025 03:11:33 +0000
Message-ID: <286672.c2716290927@nixpkgs.nixlore.dev>
In-Reply-To: <286672@nixpkgs.nixlore.dev>
References: <286672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286672#issuecomment-2716290927
X-GitHub-Login: noah-thor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found [the code](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/grub/install-grub.pl#L310-L344) for the grub configuration generation, it looks like grub might have more ability do this magic. However I do still think we can get the same end with systemd-boot. We can create that "fake" entry NixOS, which always mirrors the latest entry. That way if "NixOS" was last selected it will remain last selected but if you add a generation "NixOS" will now point to that generation. If you select a specific generation, the choice will be remembered even if you generate a new generation.
