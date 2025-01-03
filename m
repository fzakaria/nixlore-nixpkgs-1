From: "melvyn" <melvyn2@dnsense.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seafile-server: apply GCC 14 compatibility patch
Date: Fri, 03 Jan 2025 23:51:29 +0000
Message-ID: <370753.patch.3d8dc15ab30b@nixpkgs.nixlore.dev>
In-Reply-To: <370753@nixpkgs.nixlore.dev>
References: <370753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370753/commits/3d8dc15ab30b5fa6f20e42c357817e337ee0ba3a
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seafile-server/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/se/seafile-server/package.nix b/pkgs/by-name/se/seafile-server/package.nix
index f9510c3c5fb6..0c030b9d8e27 100644
--- a/pkgs/by-name/se/seafile-server/package.nix
+++ b/pkgs/by-name/se/seafile-server/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   python3,
   autoreconfHook,
@@ -69,6 +70,14 @@ stdenv.mkDerivation {
     oniguruma
   ];
 
+  patches = [
+    # https://github.com/haiwen/seafile-server/pull/658
+    (fetchpatch {
+      url = "https://github.com/haiwen/seafile-server/commit/8029a11a731bfe142af43f230f47b93811ebaaaa.patch";
+      hash = "sha256-AWNDXIyrKXgqgq3p0m8+s3YH8dKxWnf7uEMYzSsjmX4=";
+    })
+  ];
+
   postInstall = ''
     mkdir -p $out/share/seafile/sql
     cp -r scripts/sql $out/share/seafile
