From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ares-rs: mark as broken on darwin
Date: Tue, 20 May 2025 06:41:29 +0000
Message-ID: <408968.patch.98446992b4f8@nixpkgs.nixlore.dev>
In-Reply-To: <408968@nixpkgs.nixlore.dev>
References: <408968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408968/commits/98446992b4f87e50f64b7bf4261f4f8541f5797f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed13d8a02f3b9be7b7bd99e358bfa63984f43e40)
---
 pkgs/by-name/ar/ares-rs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ar/ares-rs/package.nix b/pkgs/by-name/ar/ares-rs/package.nix
index 21e41d5b1aa6..4e7ba2a2b08e 100644
--- a/pkgs/by-name/ar/ares-rs/package.nix
+++ b/pkgs/by-name/ar/ares-rs/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
@@ -36,5 +37,6 @@ rustPlatform.buildRustPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
     mainProgram = "ares";
+    broken = stdenv.isDarwin;
   };
 }
