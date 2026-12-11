From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] paseo: fix desktop darwin build
Date: Fri, 11 Dec 2026 14:24:44 +0000
Message-ID: <600835.patch.049ba1af63d5@nixpkgs.nixlore.dev>
In-Reply-To: <600835@nixpkgs.nixlore.dev>
References: <600835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600835/commits/049ba1af63d532543f03fa63070fd345a53dc66f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI GPT-6.2 Sol in omp/19.4.0

(cherry picked from commit 38390077b9bc311561901fe79566d3b40e9dcb30)
---
 pkgs/by-name/pa/paseo/desktop.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/paseo/desktop.nix b/pkgs/by-name/pa/paseo/desktop.nix
index ed5dbf2fb262..3548e76a7846 100644
--- a/pkgs/by-name/pa/paseo/desktop.nix
+++ b/pkgs/by-name/pa/paseo/desktop.nix
@@ -6,6 +6,7 @@
   src,
   version,
 
+  actool,
   autoPatchelfHook,
   buildNpmPackage,
   copyDesktopItems,
@@ -40,6 +41,7 @@ buildNpmPackage {
     makeWrapper
     python3
   ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ actool ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     autoPatchelfHook
     copyDesktopItems
