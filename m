From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/34] libvirt-glib: Fix build with libxml2 2.12
Date: Tue, 21 Nov 2023 21:30:33 +0000
Message-ID: <269060.patch.991de4cc24bb@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060/commits/991de4cc24bb24ef117eea49ad1298e766a4e0f6
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvirt-glib/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libvirt-glib/default.nix b/pkgs/development/libraries/libvirt-glib/default.nix
index bb855ac767ee..a712762e954d 100644
--- a/pkgs/development/libraries/libvirt-glib/default.nix
+++ b/pkgs/development/libraries/libvirt-glib/default.nix
@@ -33,7 +33,17 @@ stdenv.mkDerivation rec {
     # Fix build with GLib 2.70
     (fetchpatch {
       url = "https://gitlab.com/libvirt/libvirt-glib/-/commit/9a34c4ea55e0246c34896e48b8ecd637bc559ac7.patch";
-      sha256 = "UU70uTi55EzPMuLYVKRzpVcd3WogeAtWAWEC2hWlR7k=";
+      hash = "sha256-UU70uTi55EzPMuLYVKRzpVcd3WogeAtWAWEC2hWlR7k=";
+    })
+
+    # Fix build with libxml2 2.12
+    (fetchpatch {
+      url = "https://gitlab.com/libvirt/libvirt-glib/-/commit/56acbe8a0765a02418f80fb3599b3cf7160ef446.patch";
+      hash = "sha256-LmhgIzxxvZaoPI5cOMCdmYjO0oEiDFTq4TEKCRKlRw0=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.com/libvirt/libvirt-glib/-/commit/bcc82de1d74057f6d124c2eaff0ac97cbbf52657.patch";
+      hash = "sha256-6Xo/plNN7My5K7vW0FYENhbjti9XkFwSjUs8yrJAqpI=";
     })
   ];
 
