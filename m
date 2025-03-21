From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] kore: fix build
Date: Fri, 21 Mar 2025 21:22:45 +0000
Message-ID: <391950.patch.566dcac043d2@nixpkgs.nixlore.dev>
In-Reply-To: <391950@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950/commits/566dcac043d2fd941dfb682ec07b59e284adc877
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kore/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ko/kore/package.nix b/pkgs/by-name/ko/kore/package.nix
index 34b5612d9b1f..d6b32fe06456 100644
--- a/pkgs/by-name/ko/kore/package.nix
+++ b/pkgs/by-name/ko/kore/package.nix
@@ -27,6 +27,10 @@ stdenv.mkDerivation rec {
     yajl
   ];
 
+  nativeBuildInputs = [
+    postgresql_16.pg_config
+  ];
+
   makeFlags = [
     "PREFIX=${placeholder "out"}"
     "ACME=1"
