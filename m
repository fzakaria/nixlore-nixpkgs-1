From: "Relief Melone" <relief.melone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] added nativeBuildInputs
Date: Tue, 13 May 2025 08:21:26 +0000
Message-ID: <406702.patch.7ec6f94e0d3a@nixpkgs.nixlore.dev>
In-Reply-To: <406702@nixpkgs.nixlore.dev>
References: <406702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406702/commits/7ec6f94e0d3aa6424dbd1669b8d256462aaba181
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/vscode-js-debug/default.nix  | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
index 2ed61107e3f7..8455cc02609f 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
@@ -26,6 +26,13 @@ let
     npmPackFlags = [ "--ignore-scripts" "--legacy-peer-deps" ];
     makeCacheWritable = true;
 
+    nativeBuildInputs = with pkgs; [
+      pkg-config
+      libsecret
+      gcc
+      node-gyp
+    ];
+
     NODE_OPTIONS = "--openssl-legacy-provider";
   });
 
