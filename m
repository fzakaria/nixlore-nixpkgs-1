From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mx-takeover: disable on darwin
Date: Mon, 19 May 2025 17:23:48 +0000
Message-ID: <408799.patch.c0c54903b13d@nixpkgs.nixlore.dev>
In-Reply-To: <408799@nixpkgs.nixlore.dev>
References: <408799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408799/commits/c0c54903b13d20a1590abc1963f4a4fd0e24fdef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mx/mx-takeover/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mx/mx-takeover/package.nix b/pkgs/by-name/mx/mx-takeover/package.nix
index 8a433ffd8689..d3e54e541cc6 100644
--- a/pkgs/by-name/mx/mx-takeover/package.nix
+++ b/pkgs/by-name/mx/mx-takeover/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
 }:
@@ -29,5 +30,6 @@ buildGoModule rec {
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
     mainProgram = "mx-takeover";
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
