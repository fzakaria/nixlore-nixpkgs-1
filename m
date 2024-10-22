From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] xapian-omega: provide xapian template directory
Date: Tue, 22 Oct 2024 00:12:26 +0000
Message-ID: <350376.patch.0c4f7358915b@nixpkgs.nixlore.dev>
In-Reply-To: <350376@nixpkgs.nixlore.dev>
References: <350376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350376/commits/0c4f7358915b8c7a86bc6283f1537cf0ee68020b
X-GitHub-Login: keatonhasse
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
