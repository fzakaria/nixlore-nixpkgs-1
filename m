From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-boot: Simpler windows dual booting
Date: Tue, 08 Oct 2024 06:29:24 +0000
Message-ID: <344327.rc1791272348@nixpkgs.nixlore.dev>
In-Reply-To: <344327.rc1789254694@nixpkgs.nixlore.dev>
References: <344327@nixpkgs.nixlore.dev> <344327.rc1789254694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344327#discussion_r1791272348
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -349,6 +380,82 @@ in {
> [...]
> +        a menu entry for each installation manually.
> +
> +        The attribute name is the title of the menu entry.
> +      '';
> +      example = literalExpression ''
> +        {
> +          "Windows 10".efiDeviceHandle = "HD0c3";
> +          "Windows 11... Are you sure about this?" = {

I would prefer to make it completely neutral. We have all kinds of people using nixpkgs, and iirc windows support is actually being worked on. So I think that these things can come across as ostracising to windows users.
