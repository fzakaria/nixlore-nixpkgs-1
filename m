From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/34] gupnp: Fix build with libxml2 2.12
Date: Tue, 21 Nov 2023 21:30:30 +0000
Message-ID: <269060.patch.efc84e25085e@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060/commits/efc84e25085e6b35c7ac67d310e67c1eb7217b5d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gupnp/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/gupnp/default.nix b/pkgs/development/libraries/gupnp/default.nix
index 4a8b250d2644..35a11a07c429 100644
--- a/pkgs/development/libraries/gupnp/default.nix
+++ b/pkgs/development/libraries/gupnp/default.nix
@@ -50,6 +50,14 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.gnome.org/GNOME/gupnp/-/commit/bc56f02b0f89e96f2bd74af811903d9931965f58.patch";
       hash = "sha256-KCHlq7Es+WLIWKgIgGVTaHarVQIiZPEi5r6nMAhXTgY=";
     })
+
+    # Fix build against libxml2 2.12
+    # https://gitlab.gnome.org/GNOME/gupnp/-/merge_requests/35
+    (fetchpatch2 {
+      name = "libxml2-2.12-fix.patch";
+      url = "https://gitlab.gnome.org/GNOME/gupnp/-/commit/387ca6714bcef64399e1bfdd599612cf3f9e75db.patch";
+      hash = "sha256-Dy0kOOT27+HQIZBfEsOus9+ibLWc2Wtni63lAp7jIWw=";
+    })
   ];
 
   depsBuildBuild = [
