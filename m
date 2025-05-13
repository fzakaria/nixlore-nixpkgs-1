From: "Relief Melone" <relief.melone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] making cache writable
Date: Tue, 13 May 2025 08:21:25 +0000
Message-ID: <406702.patch.7dbd5f6147ec@nixpkgs.nixlore.dev>
In-Reply-To: <406702@nixpkgs.nixlore.dev>
References: <406702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406702/commits/7dbd5f6147ec47fdd5a6d16e75af2dc3ef36c260
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/vscode-js-debug/default.nix       | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
index 0514fb785770..2ed61107e3f7 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
@@ -24,6 +24,8 @@ let
 
     npmDepsHash = "sha256-4SweyCohiTAMhGFwqmtQtmyic3/34azMTou6vpM2Bqo=";
     npmPackFlags = [ "--ignore-scripts" "--legacy-peer-deps" ];
+    makeCacheWritable = true;
+
     NODE_OPTIONS = "--openssl-legacy-provider";
   });
 
