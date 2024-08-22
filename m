From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] cassandra: add meta.sourceProvenance information
Date: Thu, 22 Aug 2024 10:51:32 +0000
Message-ID: <336519.patch.a430d80b9af1@nixpkgs.nixlore.dev>
In-Reply-To: <336519@nixpkgs.nixlore.dev>
References: <336519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336519/commits/a430d80b9af17ad6f736e6f929f263e1941ec828
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/cassandra/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
index 51ab6ac13326..f7f5f36a6d0e 100644
--- a/pkgs/servers/nosql/cassandra/generic.nix
+++ b/pkgs/servers/nosql/cassandra/generic.nix
@@ -122,6 +122,10 @@ stdenv.mkDerivation rec {
     description = "Massively scalable open source NoSQL database";
     platforms = platforms.unix;
     license = licenses.asl20;
+    sourceProvenance = with sourceTypes; [
+      binaryBytecode
+      binaryNativeCode  # bundled dependency libsigar
+    ];
     maintainers = [ maintainers.roberth ];
   } // extraMeta;
 }
