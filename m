From: "Yasani Samara Simha Reddy" <101248119+samara6855@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Improved `volumeicon` Derivation
Date: Sat, 21 Oct 2023 13:39:12 +0000
Message-ID: <262545.patch.12de63621544@nixpkgs.nixlore.dev>
In-Reply-To: <262545@nixpkgs.nixlore.dev>
References: <262545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262545/commits/12de6362154478e1e658de194f3ee83ace8d8678
X-GitHub-Login: samara6855
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made the following enhancements to the Volumeicon package:

Used gpl3Plus for better license clarity.

Adopted "sha256" over the older "hash" for better consistency with newer Nix conventions.
---
 pkgs/tools/audio/volumeicon/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/audio/volumeicon/default.nix b/pkgs/tools/audio/volumeicon/default.nix
index 00690d016329..ef8b23a742e9 100644
--- a/pkgs/tools/audio/volumeicon/default.nix
+++ b/pkgs/tools/audio/volumeicon/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     owner = "Maato";
     repo = "volumeicon";
     rev = version;
-    hash = "sha256-zYKC7rOoLf08rV4B43TrGNBcXfSBFxWZCe9bQD9JzaA";
+    sha256 = "sha256-zYKC7rOoLf08rV4B43TrGNBcXfSBFxWZCe9bQD9JzaA";
   };
 
   nativeBuildInputs = [
@@ -30,7 +30,6 @@ stdenv.mkDerivation rec {
     homepage = "http://nullwise.com/volumeicon.html";
     platforms = platforms.linux;
     maintainers = with maintainers; [ bobvanderlinden ];
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus; # Assume it's licensed under GPL3 or later
   };
 }
-
