From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] concord: Expose shared object library
Date: Thu, 24 Apr 2025 00:45:16 +0000
Message-ID: <401279.patch.66aab274b46b@nixpkgs.nixlore.dev>
In-Reply-To: <401279@nixpkgs.nixlore.dev>
References: <401279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401279/commits/66aab274b46babbe72197dec289bcc0d5d778719
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/concord/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/concord/package.nix b/pkgs/by-name/co/concord/package.nix
index 51d8ff85adfe..8364ef112448 100644
--- a/pkgs/by-name/co/concord/package.nix
+++ b/pkgs/by-name/co/concord/package.nix
@@ -16,13 +16,21 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Ak1eOLwmz3XkWpRrzgf0ayzb8Q9B6uWXfkhrdBLA2Uw=";
   };
 
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
-
   buildInputs = [ curl ];
 
+  makeFlags =
+    [
+      "PREFIX=${placeholder "out"}"
+      "all"
+      "shared"
+    ]
+    ++ (lib.optional (stdenv.isDarwin) [
+      "shared_osx"
+    ]);
+
   meta = {
     description = "Discord API wrapper library made in C";
-    homepage = "https://cogmasters.github.io/concord/";
+    homepage = "https://cogmasters.github.io/concord";
     changelog = "https://github.com/Cogmasters/concord/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sigmanificient ];
