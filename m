From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xapian-omega: provide xapian template directory
Date: Tue, 29 Oct 2024 17:13:44 +0000
Message-ID: <352144.patch.1216c23bcad9@nixpkgs.nixlore.dev>
In-Reply-To: <352144@nixpkgs.nixlore.dev>
References: <352144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352144/commits/1216c23bcad97bed7e85f9f3d8e82a5b01639ade
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These templates are kinda important for the default `omega` CGI server
configuration to work.
---
 pkgs/development/libraries/xapian/tools/omega/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/xapian/tools/omega/default.nix b/pkgs/development/libraries/xapian/tools/omega/default.nix
index 0bfb9c6326aa..adde4f0c3420 100644
--- a/pkgs/development/libraries/xapian/tools/omega/default.nix
+++ b/pkgs/development/libraries/xapian/tools/omega/default.nix
@@ -12,6 +12,11 @@ stdenv.mkDerivation rec {
   buildInputs = [ xapian perl pcre2 zlib libmagic ];
   nativeBuildInputs = [ pkg-config ];
 
+  postInstall = ''
+    mkdir -p $out/share/omega
+    cp -r templates $out/share/omega
+  '';
+
   meta = with lib; {
     description = "Indexer and CGI search front-end built on Xapian library";
     homepage = "https://xapian.org/";
