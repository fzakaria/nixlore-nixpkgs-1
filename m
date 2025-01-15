From: "Yugen" <134605846+i01011001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] added dep for new plugin
Date: Wed, 15 Jan 2025 11:41:27 +0000
Message-ID: <374028.patch.153ce9e29bb7@nixpkgs.nixlore.dev>
In-Reply-To: <374028@nixpkgs.nixlore.dev>
References: <374028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374028/commits/153ce9e29bb758dfa25defc72b789a93b3d124e8
X-GitHub-Login: i01011001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 47053c2da49a..19887b2a7277 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3301,6 +3301,10 @@ in
     ];
   };
 
+  typr = super.typr.overrideAttrs {
+    dependencies = with self; [ volt ];
+  };
+
   unicode-vim =
     let
       unicode-data = fetchurl {
