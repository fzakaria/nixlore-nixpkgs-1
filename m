From: "Adrian Perez" <adrian@adrianperez.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazecor: rule for Dygma Defy serial dev
Date: Thu, 17 Oct 2024 06:42:54 +0000
Message-ID: <349215.patch.04eb48671153@nixpkgs.nixlore.dev>
In-Reply-To: <349215@nixpkgs.nixlore.dev>
References: <349215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349215/commits/04eb486711537e0c162311570f9703e09bea2033
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazecor/60-dygma.rules | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ba/bazecor/60-dygma.rules b/pkgs/by-name/ba/bazecor/60-dygma.rules
index 64ae68aac5ce..c5e50f408a96 100644
--- a/pkgs/by-name/ba/bazecor/60-dygma.rules
+++ b/pkgs/by-name/ba/bazecor/60-dygma.rules
@@ -3,6 +3,9 @@ SUBSYSTEMS=="usb", ATTRS{idVendor}=="1209", ATTRS{idProduct}=="2200", MODE="0660
 # bootloader mode
 SUBSYSTEMS=="usb", ATTRS{idVendor}=="1209", ATTRS{idProduct}=="2201", MODE="0660", TAG+="uaccess"
 
+# Dygma Defy
+SUBSYSTEM=="tty", ATTRS{idVendor}=="35ef", ATTRS{idProduct}=="0012", TAG+="uaccess"
+
 # Dygma USB Keyboards Vendor ID
 SUBSYSTEMS=="usb", ATTRS{idVendor}=="35ef", MODE="0660", TAG+="uaccess"
 # bootloader mode
