From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opentabletdriver: install libinput quirks
Date: Thu, 08 May 2025 23:35:09 +0000
Message-ID: <405409.patch.9b0d7ac8a81a@nixpkgs.nixlore.dev>
In-Reply-To: <405409@nixpkgs.nixlore.dev>
References: <405409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405409/commits/9b0d7ac8a81aefb8c9460fa642484619ac167a7a
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentabletdriver/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/opentabletdriver/package.nix b/pkgs/by-name/op/opentabletdriver/package.nix
index 1e682d20123e..785969e72e7a 100644
--- a/pkgs/by-name/op/opentabletdriver/package.nix
+++ b/pkgs/by-name/op/opentabletdriver/package.nix
@@ -100,6 +100,10 @@ buildDotnetModule (finalAttrs: {
 
     install -Dm644 $src/OpenTabletDriver.UX/Assets/otd.png -t $out/share/pixmaps
 
+    # Copy libinput quirks
+    mkdir -p $out/share/libinput
+    cp eng/linux/Generic/usr/share/libinput/* $out/share/libinput
+
     # Generate udev rules from source
     mkdir -p $out/lib/udev/rules.d
     ./generate-rules.sh > $out/lib/udev/rules.d/70-opentabletdriver.rules
