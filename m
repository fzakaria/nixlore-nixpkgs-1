From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] coturn: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:56:09 +0000
Message-ID: <601289.patch.15138188409c@nixpkgs.nixlore.dev>
In-Reply-To: <601289@nixpkgs.nixlore.dev>
References: <601289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601289/commits/15138188409cc3c1c89f9b03acb38733e0b0da4c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coturn/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/co/coturn/package.nix b/pkgs/by-name/co/coturn/package.nix
index d34beffc3fe2..198970d98603 100644
--- a/pkgs/by-name/co/coturn/package.nix
+++ b/pkgs/by-name/co/coturn/package.nix
@@ -22,8 +22,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-YbAa3sRYqnREVcI//vIFedScXuvxAhKlej/MnFxgm5c=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
+    sqlite # sqlite3 creates the empty turndb
   ];
 
   buildInputs = [
