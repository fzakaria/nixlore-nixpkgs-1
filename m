From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: fix editorconfig ci check
Date: Wed, 14 May 2025 15:35:20 +0000
Message-ID: <407058.patch.f3093674218c@nixpkgs.nixlore.dev>
In-Reply-To: <407058@nixpkgs.nixlore.dev>
References: <407058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407058/commits/f3093674218c06d661841e28aa48345c7ed26118
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .editorconfig                                             | 8 ++++++++
 .../cuda-modules/cuda/manifests/redistrib_12.4.0.json     | 2 +-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/.editorconfig b/.editorconfig
index 0d02c430aef7..44effee10ef0 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -89,3 +89,11 @@ insert_final_newline = unset
 # Keep this hint at the bottom:
 # Please don't add entries for subfolders here.
 # Create <subfolder>/.editorconfig instead.
+
+# Added to avoid mass-rebuild in stable
+[pkgs/build-support/kernel/paths-from-graph.pl]
+trim_trailing_whitespace = unset
+
+# Added to avoid mass-rebuild in stable
+[pkgs/by-name/po/polkit/system_bus.conf]
+trim_trailing_whitespace = unset
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.4.0.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.4.0.json
index 6eca2bee6106..2f7f5bedcc9b 100644
--- a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.4.0.json
+++ b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.4.0.json
@@ -1202,4 +1202,4 @@
             "size": "518841"
         }
     }
-}
\ No newline at end of file
+}
