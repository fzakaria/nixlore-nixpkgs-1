From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] fetchcvs: set meta.repository attribute
Date: Mon, 29 Jul 2024 02:08:05 +0000
Message-ID: <330756.patch.eeadfba080c0@nixpkgs.nixlore.dev>
In-Reply-To: <330756@nixpkgs.nixlore.dev>
References: <330756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330756/commits/eeadfba080c0b12a4de047a7e6e44b4f76ad5ca6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchcvs/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchcvs/default.nix b/pkgs/build-support/fetchcvs/default.nix
index 43a10c3aa552..5acb1855f3ce 100644
--- a/pkgs/build-support/fetchcvs/default.nix
+++ b/pkgs/build-support/fetchcvs/default.nix
@@ -18,5 +18,7 @@ stdenvNoCC.mkDerivation {
   outputHash = sha256;
 
   inherit cvsRoot module sha256 tag date;
+
+  meta.repository = [ cvsRoot ];
 }
 )
