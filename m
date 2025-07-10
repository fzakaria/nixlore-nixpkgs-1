From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wxsqlite3: add test
Date: Thu, 10 Jul 2025 15:19:28 +0000
Message-ID: <424078.patch.4bcccbcc9a1e@nixpkgs.nixlore.dev>
In-Reply-To: <424078@nixpkgs.nixlore.dev>
References: <424078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424078/commits/4bcccbcc9a1efcd4f34a0f234a90a11c48ce22de
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taken from https://github.com/utelle/wxsqlite3/blob/c388d8daf1e3e0e63b43cb4c94f16a28b425293f/.github/workflows/ci4wxsqlite3.yml#L40
---
 pkgs/by-name/wx/wxsqlite3/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/wx/wxsqlite3/package.nix b/pkgs/by-name/wx/wxsqlite3/package.nix
index 1ad08d1249b6..9199d8e7ef29 100644
--- a/pkgs/by-name/wx/wxsqlite3/package.nix
+++ b/pkgs/by-name/wx/wxsqlite3/package.nix
@@ -29,6 +29,16 @@ stdenv.mkDerivation rec {
     wxGTK32
   ];
 
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    ./samples/minimal -t -s ./samples
+
+    runHook postCheck
+  '';
+
   meta = with lib; {
     homepage = "https://utelle.github.io/wxsqlite3/";
     description = "C++ wrapper around the public domain SQLite 3.x for wxWidgets";
