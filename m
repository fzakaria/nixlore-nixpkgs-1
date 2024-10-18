From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calamares: improve unfree check box description
Date: Fri, 18 Oct 2024 08:25:19 +0000
Message-ID: <349447.rc1806094852@nixpkgs.nixlore.dev>
In-Reply-To: <349447.rc1805946345@nixpkgs.nixlore.dev>
References: <349447@nixpkgs.nixlore.dev> <349447.rc1805946345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349447#discussion_r1806094852
X-GitHub-Login: emilazy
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

> Unfree license does not mean it's not open source. There are plenty of open source licenses and projects that violate some aspect of the four freedoms.

I‘m confused – do you mean “source‐available” licenses? It’s generally widely agreed that “open source” and “Free software” are essentially synonyms modulo political connotations (hence terms like “FOSS”), and the “open source” terminology was popularized by the Open Source Initiative, which is generally considered one of the canonical sources for FOSS licence approvals and whose [Open Source Definition](https://opensource.org/osd) is based on Debian’s DFSG and [covers essentially the exact same requirements as the Four Freedoms](https://en.wikipedia.org/w/index.php?title=The_Free_Software_Definition&oldid=1244014290#Comparison_with_The_Open_Source_Definition). I think “not open source” is exactly the intended connotation of `lib.licenses.unfree{,Redistributable}`.
