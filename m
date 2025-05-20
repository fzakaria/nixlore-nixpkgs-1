From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mx-takeover: disable on darwin
Date: Tue, 20 May 2025 06:38:42 +0000
Message-ID: <408960.patch.06d02daff6ec@nixpkgs.nixlore.dev>
In-Reply-To: <408960@nixpkgs.nixlore.dev>
References: <408960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408960/commits/06d02daff6ecb5928f0319c9aa5e5b0ca6d5f979
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c0c54903b13d20a1590abc1963f4a4fd0e24fdef)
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
