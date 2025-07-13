From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gemini-cli: fix updater script
Date: Sun, 13 Jul 2025 08:17:29 +0000
Message-ID: <424768.patch.42430abbac09@nixpkgs.nixlore.dev>
In-Reply-To: <424768@nixpkgs.nixlore.dev>
References: <424768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424768/commits/42430abbac09c25fa595b68a01b15c525a8c4d0a
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemini-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
index 962596d20570..d9c15b5cdef8 100644
--- a/pkgs/by-name/ge/gemini-cli/package.nix
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -53,7 +53,10 @@ buildNpmPackage (finalAttrs: {
     chmod +x "$out/bin/gemini"
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+    ignoredVersions = "-nightly|-rc";
+  };
 
   meta = {
     description = "AI agent that brings the power of Gemini directly into your terminal";
