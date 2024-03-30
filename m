From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] fetchcvs: set meta.repository attribute
Date: Sat, 30 Mar 2024 17:50:18 +0000
Message-ID: <300286.patch.11cae70896f3@nixpkgs.nixlore.dev>
In-Reply-To: <300286@nixpkgs.nixlore.dev>
References: <300286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300286/commits/11cae70896f3dbdcaa4a48f9400b04d54ccfd883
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
