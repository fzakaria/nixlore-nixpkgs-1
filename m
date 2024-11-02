From: "Justinas Stankevicius" <justinas@justinas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] raysession: fix pipewire-jack compatibility
Date: Sat, 02 Nov 2024 19:09:27 +0000
Message-ID: <353201.patch.157f77fc2861@nixpkgs.nixlore.dev>
In-Reply-To: <353201@nixpkgs.nixlore.dev>
References: <353201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353201/commits/157f77fc2861de89e890b2621db70c1f5cc9e77d
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/raysession/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/raysession/default.nix b/pkgs/applications/audio/raysession/default.nix
index 61051f79b376..375c5d3d646c 100644
--- a/pkgs/applications/audio/raysession/default.nix
+++ b/pkgs/applications/audio/raysession/default.nix
@@ -32,7 +32,7 @@ buildPythonApplication rec {
   installFlags = [ "PREFIX=$(out)" ];
 
   makeWrapperArgs = [
-    "--prefix" "LD_LIBRARY_PATH" ":" (lib.makeLibraryPath [ libjack2 ])
+    "--suffix" "LD_LIBRARY_PATH" ":" (lib.makeLibraryPath [ libjack2 ])
   ];
 
   postFixup = ''
