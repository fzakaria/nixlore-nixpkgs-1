From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calamares: improve unfree check box description
Date: Sat, 19 Oct 2024 00:15:23 +0000
Message-ID: <349447.rc1807118007@nixpkgs.nixlore.dev>
In-Reply-To: <349447.rc1805946345@nixpkgs.nixlore.dev>
References: <349447@nixpkgs.nixlore.dev> <349447.rc1805946345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349447#discussion_r1807118007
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

"Open source" is commonly seen as synonymous with FOSS but I don't think that's universal. I would not consider it an esoteric opinion to consider them different. Anyway I'm also fine with the new wording.

> For some context: I only saw this screen in a screenshot and thought to myself: "Hm, that's a little unclear.". I've never used the graphical installer. I can imagine it might perhaps add proprietary drivers if detected though? Perhaps @vlinkz could share some insight here.

I grep'd through the code and did not see any references to any unfree software like nvidia drivers or redistributable firmware or anything else like that. The only reference to this knob in `main.py` is the part that adds `allowUnfree = true;`

https://github.com/NixOS/calamares-nixos-extensions/blob/2d6e267deb8db8d07a7b48047bae72c0000a62b4/modules/nixos/main.py#L296-L299

https://github.com/NixOS/calamares-nixos-extensions/blob/2d6e267deb8db8d07a7b48047bae72c0000a62b4/modules/nixos/main.py#L701-L704
