From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calamares: improve unfree check box description
Date: Sat, 19 Oct 2024 00:21:08 +0000
Message-ID: <349447.rc1807119455@nixpkgs.nixlore.dev>
In-Reply-To: <349447.rc1805946345@nixpkgs.nixlore.dev>
References: <349447@nixpkgs.nixlore.dev> <349447.rc1805946345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349447#discussion_r1807119455
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares/0004-Adds-unfree-qml-to-packagechooserq.patch b/pkgs/tools/misc/calamares/0004-Adds-unfree-qml-to-packagechooserq.patch
> @@ -78,7 +78,7 @@ index 000000000..5e36d77d9
>  +                    width: 600
>  +                    height: 150
>  +                    anchors.centerIn: parent
> -+                    text: qsTr("NixOS is fully open source, but it also provides software packages with unfree licenses. By default unfree packages are not allowed, but you can enable it here. If you check this box, software installed might have additional End User License Agreements (EULAs) attached. If not enabled, some hardware might not work fully when no suitable open source drivers are available.
> ")
> ++                    text: qsTr("NixOS is fully open source, but it also provides optional software packages that do not respect user freedom and are not open source. By default such unfree packages are not allowed, but you can enable it here. If you check this box, you agree that unfree software may be installed which might have additional End User License Agreements (EULAs) that you need to agree to. If not enabled, some hardware (particularly Nvidia GPUs and some WiFi chips) might not work or not work optimally.
> ")

actually, there's [a bit that removes unfree kernel module packages from `hardware-configuration.nix`](https://github.com/NixOS/calamares-nixos-extensions/blob/2d6e267deb8db8d07a7b48047bae72c0000a62b4/modules/nixos/main.py#L757-L804) when the unfree box is unchecked. Why on earth? Does `nixos-generate-config` output unfree kernel module packages sometimes?

Uh, yes, it does... Seemingly exclusively for `broadcom_sta` for some reason. That's completely wild.

https://github.com/NixOS/nixpkgs/blob/efc1c323f5c84fd7a21dbf9f7cc264dadbaa8947/nixos/modules/installer/tools/nixos-generate-config.pl#L150-L163
