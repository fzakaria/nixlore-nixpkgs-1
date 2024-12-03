From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peertube: Document current lack of darwin support in meta
Date: Tue, 03 Dec 2024 17:11:35 +0000
Message-ID: <361492.patch.f46d51206908@nixpkgs.nixlore.dev>
In-Reply-To: <361492@nixpkgs.nixlore.dev>
References: <361492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361492/commits/f46d51206908fc1e76b596acef8e1a578a86add6
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/peertube/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
index 58f9a74b8f0b..7999a2c0ddb7 100644
--- a/pkgs/servers/peertube/default.nix
+++ b/pkgs/servers/peertube/default.nix
@@ -190,7 +190,11 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.agpl3Plus;
     homepage = "https://joinpeertube.org/";
-    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
+    platforms = [
+      "x86_64-linux" "aarch64-linux"
+      # feasible, looking for maintainer to help out
+      # "x86_64-darwin" "aarch64-darwin"
+    ];
     maintainers = with maintainers; [ immae izorkin stevenroose ];
   };
 }
