From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dnstake: mark as broken on darwin
Date: Tue, 20 May 2025 06:38:36 +0000
Message-ID: <408959.patch.d20e545ab519@nixpkgs.nixlore.dev>
In-Reply-To: <408959@nixpkgs.nixlore.dev>
References: <408959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408959/commits/d20e545ab519ff0c857f18489238cda96952260a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 28422dbcc97efd82ebd5b0d645fa7dfd4fadfbc1)
---
 pkgs/by-name/dn/dnstake/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dn/dnstake/package.nix b/pkgs/by-name/dn/dnstake/package.nix
index 9bd1853aa410..e48d7e3ca11d 100644
--- a/pkgs/by-name/dn/dnstake/package.nix
+++ b/pkgs/by-name/dn/dnstake/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
 }:
@@ -24,5 +25,6 @@ buildGoModule rec {
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
     mainProgram = "dnstake";
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
