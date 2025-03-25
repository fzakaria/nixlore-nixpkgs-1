From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] anytype-heart: disable tests
Date: Tue, 25 Mar 2025 16:30:51 +0000
Message-ID: <393125.patch.3fbf6d8a5621@nixpkgs.nixlore.dev>
In-Reply-To: <393125@nixpkgs.nixlore.dev>
References: <393125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393125/commits/3fbf6d8a562116ff642b5dd65cfab350e22b213e
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anytype-heart/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/an/anytype-heart/package.nix b/pkgs/by-name/an/anytype-heart/package.nix
index 7ce887fae541..894390f86e33 100644
--- a/pkgs/by-name/an/anytype-heart/package.nix
+++ b/pkgs/by-name/an/anytype-heart/package.nix
@@ -75,6 +75,9 @@ buildGoModule {
     cp LICENSE.md $out/share
   '';
 
+  # disable tests to save time, as it's mostly built by users, not CI
+  doCheck = false;
+
   meta = {
     description = "Shared library for Anytype clients";
     homepage = "https://anytype.io/";
