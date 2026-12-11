From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] texworks: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:14:49 +0000
Message-ID: <600997.patch.fea4a7de5832@nixpkgs.nixlore.dev>
In-Reply-To: <600997@nixpkgs.nixlore.dev>
References: <600997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600997/commits/fea4a7de58326bafeb217c22e61ad0a9e19adf61
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/texworks/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/texworks/package.nix b/pkgs/by-name/te/texworks/package.nix
index 3f474841dc8e..255e6ddbefdb 100644
--- a/pkgs/by-name/te/texworks/package.nix
+++ b/pkgs/by-name/te/texworks/package.nix
@@ -27,11 +27,16 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-JygsOTryLXpFodwPGbPH3Baawl8k1Qkx2StZ1naInCc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
     qt6.wrapQtAppsHook
-  ];
+  ]
+  # Interpreter component of FindPython
+  ++ lib.optional withPython python3;
 
   buildInputs = [
     hunspell
