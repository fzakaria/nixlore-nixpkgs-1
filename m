From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] stalwart-mail: disable tests on aarch64
Date: Tue, 14 May 2024 23:58:58 +0000
Message-ID: <311795.patch.aa80dd4fc07b@nixpkgs.nixlore.dev>
In-Reply-To: <311795@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795/commits/aa80dd4fc07b194e95485ae9ae09a4f4da47e0e8
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-mail/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
index 642c3823049c..871305321b1e 100644
--- a/pkgs/by-name/st/stalwart-mail/package.nix
+++ b/pkgs/by-name/st/stalwart-mail/package.nix
@@ -124,6 +124,8 @@ rustPlatform.buildRustPackage {
     "--skip=backend::sqlite::pool::SqliteConnectionManager::with_init"
   ];
 
+  doCheck = !(stdenv.isLinux && stdenv.isAarch64);
+
   passthru = {
     update-script = nix-update-script { };
     tests.stalwart-mail = nixosTests.stalwart-mail;
