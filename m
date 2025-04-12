From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keen4: disable updateScript
Date: Sat, 12 Apr 2025 12:38:50 +0000
Message-ID: <398131.patch.6da20943fbb8@nixpkgs.nixlore.dev>
In-Reply-To: <398131@nixpkgs.nixlore.dev>
References: <398131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398131/commits/6da20943fbb8c54fda0030e13a83c696a0a308a7
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because writeShellApplication doesn't have "version", the update script
will fail badly.
---
 pkgs/by-name/ke/keen4/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ke/keen4/package.nix b/pkgs/by-name/ke/keen4/package.nix
index 0a6f9813d016..13564b64c70c 100644
--- a/pkgs/by-name/ke/keen4/package.nix
+++ b/pkgs/by-name/ke/keen4/package.nix
@@ -30,6 +30,9 @@ writeShellApplication {
     dosbox ./KEEN4E.EXE -fullscreen -exit
   '';
 
+  # no .version attribute makes update script trip
+  passthru.updateScript = null;
+
   meta = {
     description = "Commander Keen Episode 4: Secret of the Oracle";
     homepage = "https://web.archive.org/web/20141013080934/http://www.3drealms.com/keen4/index.html";
