From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] shairport-sync-airplay2: init at 4.3.4
Date: Sat, 16 Nov 2024 09:31:27 +0000
Message-ID: <356418.patch.944252d1c885@nixpkgs.nixlore.dev>
In-Reply-To: <356418@nixpkgs.nixlore.dev>
References: <356418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356418/commits/944252d1c8856d569efc112fac1a4eb0e7ad2eab
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shairport-sync can not be build with airplay1 and airplay2 at the same time so add a variant for airplay2

(cherry picked from commit 46df617e7a5dbc0b2339bb29627e40f80658a1ca)
---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d7b98e467f9..d24f962ebb58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12308,6 +12308,10 @@ with pkgs;
 
   shairplay = callPackage ../servers/shairplay { avahi = avahi-compat; };
 
+  shairport-sync-airplay2 = shairport-sync.override {
+    enableAirplay2 = true;
+  };
+
   showoff = callPackage ../servers/http/showoff { };
 
   ruby-zoom = callPackage ../tools/text/ruby-zoom { };
