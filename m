From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] fetchhg: set meta.repository attribute
Date: Mon, 29 Jul 2024 02:08:09 +0000
Message-ID: <330756.patch.da00faf2da26@nixpkgs.nixlore.dev>
In-Reply-To: <330756@nixpkgs.nixlore.dev>
References: <330756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330756/commits/da00faf2da26274f8ed7ac00b87e2262fd402b3a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchhg/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchhg/default.nix b/pkgs/build-support/fetchhg/default.nix
index 6af886bf0934..ec022413b59f 100644
--- a/pkgs/build-support/fetchhg/default.nix
+++ b/pkgs/build-support/fetchhg/default.nix
@@ -31,4 +31,6 @@ stdenvNoCC.mkDerivation {
 
   inherit url rev;
   inherit preferLocalBuild;
+
+  meta.repository = [ url ];
 }
