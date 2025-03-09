From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskellPackages.blucontrol: jailbreak
Date: Sun, 09 Mar 2025 19:22:43 +0000
Message-ID: <388510.patch.e634937d8504@nixpkgs.nixlore.dev>
In-Reply-To: <388510@nixpkgs.nixlore.dev>
References: <388510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388510/commits/e634937d85042b98ee99bbc284e4d0c8a28b8527
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 34669ba00423..a1092d87d6eb 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2732,6 +2732,9 @@ self: super: {
       sha256 = "sha256-ZdCXMhni+RGisRODiElObW5c4hKy2giWQmWnatqeRJo=";
     }))
   ];
+
+  # jailbreak to allow deepseq >= 1.5, https://github.com/jumper149/blucontrol/issues/3
+  blucontrol = doJailbreak super.blucontrol;
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
 
 # Gogol Packages
