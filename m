From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swagger-cli: remove broken symlinks
Date: Wed, 16 Apr 2025 17:36:07 +0000
Message-ID: <399268.patch.e1ef77b401a6@nixpkgs.nixlore.dev>
In-Reply-To: <399268@nixpkgs.nixlore.dev>
References: <399268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399268/commits/e1ef77b401a65f2eeac3f0b4992749b566e671a5
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swagger-cli/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sw/swagger-cli/package.nix b/pkgs/by-name/sw/swagger-cli/package.nix
index f78dd09b46a4..5b72e1e8d5d4 100644
--- a/pkgs/by-name/sw/swagger-cli/package.nix
+++ b/pkgs/by-name/sw/swagger-cli/package.nix
@@ -21,6 +21,10 @@ buildNpmPackage rec {
     npm run bump
   '';
 
+  postInstall = ''
+    find $out/lib/node_modules -xtype l -delete
+  '';
+
   meta = with lib; {
     description = "Swagger 2.0 and OpenAPI 3.0 command-line tool";
     homepage = "https://apitools.dev/swagger-cli/";
