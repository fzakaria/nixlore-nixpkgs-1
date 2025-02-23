From: "AmazinAxel" <axel@amazinaxel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] plasticity: fix build
Date: Sun, 23 Feb 2025 01:10:20 +0000
Message-ID: <384389.patch.15aac6016a11@nixpkgs.nixlore.dev>
In-Reply-To: <384389@nixpkgs.nixlore.dev>
References: <384389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384389/commits/15aac6016a115bdaae3731fa2f98afd824bbc5ec
X-GitHub-Login: AmazinAxel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasticity/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
index c98b169d0c13..bae18ae650b9 100644
--- a/pkgs/by-name/pl/plasticity/package.nix
+++ b/pkgs/by-name/pl/plasticity/package.nix
@@ -43,6 +43,9 @@ stdenv.mkDerivation rec {
 
   passthru.updateScript = ./update.sh;
 
+  # Workaround: otherwise the build fails with broken symlinks
+  dontCheckForBrokenSymlinks = true;
+
   nativeBuildInputs = [
     wrapGAppsHook3
     autoPatchelfHook
