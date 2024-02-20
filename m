From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trurl: drop now-obsolete `postPatch`
Date: Tue, 20 Feb 2024 18:38:08 +0000
Message-ID: <290232.patch.5d8721287150@nixpkgs.nixlore.dev>
In-Reply-To: <290232@nixpkgs.nixlore.dev>
References: <290232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290232/commits/5d8721287150610aca0f9baa077b15a87ae8e526
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was only an issue with the 0.9 release, which has been corrected
with 0.10 since then.

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/tools/networking/trurl/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/tools/networking/trurl/default.nix b/pkgs/tools/networking/trurl/default.nix
index faa87fe9c3d6..3f5b4caff91a 100644
--- a/pkgs/tools/networking/trurl/default.nix
+++ b/pkgs/tools/networking/trurl/default.nix
@@ -11,13 +11,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-/eivtsxNzW6IlX08Zfnj06C1kdaaRs4yvqLlbBuo8ec=";
   };
 
-  # The version number was forgotten to be updated for the release,
-  # so do it manually in the meantime.
-  # See https://github.com/curl/trurl/discussions/244#discussioncomment-7436369
-  postPatch = ''
-    substituteInPlace version.h --replace 0.8 0.10
-  '';
-
   outputs = [ "out" "dev" "man" ];
   separateDebugInfo = stdenv.isLinux;
 
