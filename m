From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabtap: 1.43 -> 1.44.1
Date: Wed, 16 Apr 2025 09:29:10 +0000
Message-ID: <399149.patch.29a2e60f9173@nixpkgs.nixlore.dev>
In-Reply-To: <399149@nixpkgs.nixlore.dev>
References: <399149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399149/commits/29a2e60f91733a42aed9c01d80bb86a8c3598ec6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rabtap/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rabtap/package.nix b/pkgs/by-name/ra/rabtap/package.nix
index 91b312e2bedc..1fdb26d34746 100644
--- a/pkgs/by-name/ra/rabtap/package.nix
+++ b/pkgs/by-name/ra/rabtap/package.nix
@@ -6,16 +6,20 @@
 
 buildGoModule rec {
   pname = "rabtap";
-  version = "1.43";
+  version = "1.44.1";
 
   src = fetchFromGitHub {
     owner = "jandelgado";
     repo = "rabtap";
     rev = "v${version}";
-    sha256 = "sha256-OUpDk6nfVbz/KP7vZeZV2JfbCzh/KcuxG015/uxYuEI=";
+    sha256 = "sha256-mW2O8/22zbA3/wpYkQHCI0z8EEL0Wyud2TD5vNUJrNI=";
   };
 
-  vendorHash = "sha256-V7AkqmEbwuW2Ni9b00Zd22ugk9ScGWf5wauHcQwG7b0=";
+  vendorHash = "sha256-Yi4vH3UMOE//p3H9iCR5RY3SjjR0mu2sBRx8WK57Dq8=";
+
+  ldflags = [
+    "-X main.BuildVersion=v${version}"
+  ];
 
   meta = with lib; {
     description = "RabbitMQ wire tap and swiss army knife";
