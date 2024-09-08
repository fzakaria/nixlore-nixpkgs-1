From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.lomiri: Fix default values for new D-Bus properties
Date: Sun, 08 Sep 2024 20:46:15 +0000
Message-ID: <340595.patch.6870691a89fc@nixpkgs.nixlore.dev>
In-Reply-To: <340595@nixpkgs.nixlore.dev>
References: <340595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340595/commits/6870691a89fc570295e64a079c5e3a81c10e9699
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://gitlab.com/ubports/development/core/lomiri/-/merge_requests/181 for details
---
 pkgs/desktops/lomiri/applications/lomiri/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/desktops/lomiri/applications/lomiri/default.nix b/pkgs/desktops/lomiri/applications/lomiri/default.nix
index 48de383fdfa2..14f90c4b3b09 100644
--- a/pkgs/desktops/lomiri/applications/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri/default.nix
@@ -79,6 +79,13 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-J9ySZgWd7KR7aU1cCRu5iirq7bi3NdLR9SZs9Pd1I8w=";
     })
 
+    # Remove when https://gitlab.com/ubports/development/core/lomiri/-/merge_requests/181 merged & in release
+    (fetchpatch {
+      name = "0101-lomiri-Fix-accountsservice-property-defaults.patch";
+      url = "https://gitlab.com/ubports/development/core/lomiri/-/commit/369c7aac242f1798ce46b1415ab6112ac5e9d095.patch";
+      hash = "sha256-ieJCA1F/ljmgwEfGXWCTQNG1A/bmiJhNH9uzzULpUEc=";
+    })
+
     # Fix greeter & related settings
     # These patches are seemingly not submitted upstream yet
     (fetchpatch {
