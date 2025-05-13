From: "Relief Melone" <relief.melone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] added buildInputs as well
Date: Tue, 13 May 2025 08:21:27 +0000
Message-ID: <406702.patch.6ca91cd9f724@nixpkgs.nixlore.dev>
In-Reply-To: <406702@nixpkgs.nixlore.dev>
References: <406702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406702/commits/6ca91cd9f724c96cf34a3ad58465008f01c5509e
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/vscode-js-debug/default.nix  | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
index 8455cc02609f..8f348af9b835 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
@@ -33,6 +33,13 @@ let
       node-gyp
     ];
 
+    buildInputs = with pkgs; [
+      pkg-config
+      libsecret
+      gcc
+      node-gyp
+    ];
+
     NODE_OPTIONS = "--openssl-legacy-provider";
   });
 
