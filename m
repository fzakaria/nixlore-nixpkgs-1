From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/34] mate.atril: Fix build with libxml2 2.12
Date: Tue, 21 Nov 2023 21:30:45 +0000
Message-ID: <269060.patch.ba44aa798722@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060/commits/ba44aa798722c86529742778548c89053edf47d0
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/atril/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/desktops/mate/atril/default.nix b/pkgs/desktops/mate/atril/default.nix
index fcb305aab698..9c8f06c9b719 100644
--- a/pkgs/desktops/mate/atril/default.nix
+++ b/pkgs/desktops/mate/atril/default.nix
@@ -46,6 +46,13 @@ stdenv.mkDerivation rec {
       url = "https://github.com/mate-desktop/atril/commit/92f7d054d2a534bb08f92821e910625ecc0a3760.patch";
       hash = "sha256-8vFCgvs+ll+BHM6c/paPDulDWFkF4T1M/RAO8RCPYcc=";
     })
+
+    # Fix build with libxml2 2.12
+    # https://github.com/mate-desktop/atril/pull/597
+    (fetchpatch {
+      url = "https://github.com/mate-desktop/atril/commit/8349abf17c46a64e6a16f00051b6e0e9ff69342a.patch";
+      hash = "sha256-ykR8XTkRJ5YRmjiOSutQRotF0SviC+CASASsp5PLx0Q=";
+    })
   ];
 
   nativeBuildInputs = [
