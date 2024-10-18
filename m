From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calamares: improve unfree check box description
Date: Fri, 18 Oct 2024 06:35:10 +0000
Message-ID: <349447.rc1805946345@nixpkgs.nixlore.dev>
In-Reply-To: <349447.patch.742169ba7fd3@nixpkgs.nixlore.dev>
References: <349447@nixpkgs.nixlore.dev> <349447.patch.742169ba7fd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349447#discussion_r1805946345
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

> that do not respect user freedom and are not open source

This isn't really a factual statement. Unfree license does not mean it's not open source. There are plenty of open source licenses and projects that violate some aspect of the four freedoms. Hell, there are debates about which licenses do and don't violate these freedoms. I think it's better to leave interpretation out of it and just leave it as "with unfree licenses". I think we can respect our users' intelligence and leave it at that.

> it here. If you check this box, you agree that unfree software may be installed which might have additional End User License Agreements (EULAs) that you need to agree to

Frankly, this whole sentence was not the right thing to say in the first place. I don't think the installer installs unfree software *at all*, even with this checked. It should say that checking this box *allows you to add unfree software of your choice after installation*, and perhaps that it is up to you to determine the license restrictions of that software.

> If not enabled, some hardware (particularly Nvidia GPUs and some WiFi chips) might not work or not work optimally.

I don't like the word "particularly" here. To me, this word implies that these are the specific things one needs to consider, and not anything else except in esoteric cases. So I would use wording indicating that these are *common* instances, like "for instance" or something.
