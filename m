From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unl0kr: add settings to the unl0kr module
Date: Fri, 06 Sep 2024 21:57:09 +0000
Message-ID: <339787.rc1747757755@nixpkgs.nixlore.dev>
In-Reply-To: <339787.patch.29449deaf781@nixpkgs.nixlore.dev>
References: <339787@nixpkgs.nixlore.dev> <339787.patch.29449deaf781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339787#discussion_r1747757755
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
> @@ -10,18 +16,58 @@ in
> [...]
> +      "hid-generic"
> +      "usbhid"
> +
> +      "i2c-designware-core"
> +      "i2c-designware-platform"
> +      "i2c-hid-acpi"
> +
> +      "usbtouchscreen"

What is the rationale behind these ones specifically? `evdev` seems required, sure. And I suppose `hid-multitouch` and `hid-generic` make pretty obvious sense.

It's not that I'm opposed to adding the others. It just seems like it might be favoring a particular configuration? Feels like we should either be providing a minimal set of modules or a pretty comprehensive set.
