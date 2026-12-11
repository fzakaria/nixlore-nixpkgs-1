From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] paseo-hub: 0.11.0 -> 0.12.0
Date: Fri, 11 Dec 2026 14:24:39 +0000
Message-ID: <600835.patch.c33c9efd757e@nixpkgs.nixlore.dev>
In-Reply-To: <600835@nixpkgs.nixlore.dev>
References: <600835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600835/commits/c33c9efd757ee192b5f8052b2027e90a15d36c7a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/getpaseo/hub/blob/refs/tags/v0.12.0/CHANGELOG.md

(cherry picked from commit 5f0b116f5908e06dd9f1a70370a9997d3dea893d)
---
 pkgs/by-name/pa/paseo-hub/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pa/paseo-hub/package.nix b/pkgs/by-name/pa/paseo-hub/package.nix
index c1554c5abb7d..931cc1cb0ea2 100644
--- a/pkgs/by-name/pa/paseo-hub/package.nix
+++ b/pkgs/by-name/pa/paseo-hub/package.nix
@@ -8,7 +8,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo-hub";
-  version = "0.11.0";
+  version = "0.12.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -17,16 +17,11 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "hub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tsNlfJ62YktCzkzAcQMhEOozrNQlpEiZe7iwwqAooGo=";
+    hash = "sha256-5KzNym+kvRwwgsZryDTrhmarOAt8YQS1eTfCzPa4l1s=";
   };
 
-  # upstream has an invalid dep https://github.com/getpaseo/hub/pull/149
-  postPatch = ''
-    substituteInPlace package-lock.json --replace-fail hubflare cloudflare
-  '';
-
   nodejs = nodejs_26;
-  npmDepsHash = "sha256-PwY5yyviELORn6N3Benr5vi7F7UtfocFnrMGZBd9/Vw=";
+  npmDepsHash = "sha256-yEkTWWmtfO+G4vqBuL8wcGP3jwLqZ7KqGHmFEqv7gLM=";
 
   passthru.updateScript = nix-update-script { };
 
