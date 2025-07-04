From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] agorakit: add updateScript
Date: Fri, 04 Jul 2025 06:09:55 +0000
Message-ID: <422302.patch.a0634a22c331@nixpkgs.nixlore.dev>
In-Reply-To: <422302@nixpkgs.nixlore.dev>
References: <422302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422302/commits/a0634a22c3319eaa9cdddf2ac54c102646b21805
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agorakit/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ag/agorakit/package.nix b/pkgs/by-name/ag/agorakit/package.nix
index bbf42b287435..97e9a395c98d 100644
--- a/pkgs/by-name/ag/agorakit/package.nix
+++ b/pkgs/by-name/ag/agorakit/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   php82,
+  nix-update-script,
   dataDir ? "/var/lib/agorakit",
 }:
 
@@ -29,6 +30,8 @@ php82.buildComposerProject2 (finalAttrs: {
   vendorHash = "sha256-PBymOrvorGfByTBVu/r+kBxQya5qIlu07mfu4ttT7xs=";
   composerStrictValidation = false;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Web-based, open-source groupware";
     longDescription = "AgoraKit is web-based, open-source groupware for citizens' initiatives. By creating collaborative groups, people can discuss topics, organize events, store files and keep everyone updated as needed. AgoraKit is a forum, calendar, file manager and email notifier.";
