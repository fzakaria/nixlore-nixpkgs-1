From: "ahydronous" <57762816+ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] brlaser: refer to supported printer list in more concise way due to huge list.
Date: Wed, 18 Sep 2024 13:29:17 +0000
Message-ID: <342800.patch.0513a950575a@nixpkgs.nixlore.dev>
In-Reply-To: <342800@nixpkgs.nixlore.dev>
References: <342800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342800/commits/0513a950575aba431f7c74cd7e0cbaeb95076a8f
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

brlaser: newer `brlaser` upstream supports a big chunk of extra printers, making the list too large to fit onto the package info page.
Refering to the supported printers in this way also means that no edits are necessary when new printer support is added.
---
 pkgs/misc/cups/drivers/brlaser/default.nix | 33 ++--------------------
 1 file changed, 2 insertions(+), 31 deletions(-)

diff --git a/pkgs/misc/cups/drivers/brlaser/default.nix b/pkgs/misc/cups/drivers/brlaser/default.nix
index 55b3c0eef9bc..63435434bf8c 100644
--- a/pkgs/misc/cups/drivers/brlaser/default.nix
+++ b/pkgs/misc/cups/drivers/brlaser/default.nix
@@ -22,38 +22,9 @@ stdenv.mkDerivation rec {
       ''
        Although most Brother printers support a standard printer language such as PCL or PostScript, not all do. If you have a monochrome Brother laser printer (or multi-function device) and the other open source drivers don't work, this one might help.
 
-       This driver is known to work with these printers:
+       This driver is known to work with many printers in the DCP, HL and MFC series, along with a few others.
+       See the homepage for a full list.
 
-           Brother DCP-1510
-           Brother DCP-1602
-           Brother DCP-7030
-           Brother DCP-7040
-           Brother DCP-7055
-           Brother DCP-7055W
-           Brother DCP-7060D
-           Brother DCP-7065DN
-           Brother DCP-7080
-           Brother DCP-L2500D
-           Brother DCP-L2520D
-           Brother DCP-L2540DW
-           Brother HL-1110
-           Brother HL-1200
-           Brother HL-2030
-           Brother HL-2140
-           Brother HL-2220
-           Brother HL-2270DW
-           Brother HL-5030
-           Brother HL-L2300D
-           Brother HL-L2320D
-           Brother HL-L2340D
-           Brother HL-L2360D
-           Brother MFC-1910W
-           Brother MFC-7240
-           Brother MFC-7360N
-           Brother MFC-7365DN
-           Brother MFC-7840W
-           Brother MFC-L2710DW
-           Lenovo M7605D
       '';
     homepage = "https://github.com/Owl-Maintain/brlaser";
     license = licenses.gpl2Plus;
