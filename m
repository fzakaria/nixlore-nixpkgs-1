From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iproute: set color default to dark background
Date: Tue, 15 Oct 2024 12:03:41 +0000
Message-ID: <348776.patch.0a340f5f9faf@nixpkgs.nixlore.dev>
In-Reply-To: <348776@nixpkgs.nixlore.dev>
References: <348776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348776/commits/0a340f5f9faf88a804b113317812c3ceb9f1cb08
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/iproute/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/iproute/default.nix b/pkgs/os-specific/linux/iproute/default.nix
index b0a3bab126b7..07778c53e0c6 100644
--- a/pkgs/os-specific/linux/iproute/default.nix
+++ b/pkgs/os-specific/linux/iproute/default.nix
@@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
+    (fetchurl {
+      name = "color-default-to-dark-background.patch";
+      url = "https://lore.kernel.org/netdev/E1s9tE4-00000006L4I-46tH@ws2.gedalya.net/raw";
+      hash = "sha256-zZWczYOAzebuktrTuOQv9BY+0ZxFAJ+rREc3rjzU1y4=";
+    })
     (fetchurl {
       name = "musl-endian.patch";
       url = "https://lore.kernel.org/netdev/20240712191209.31324-1-contact@hacktivis.me/raw";
