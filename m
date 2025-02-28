From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] postgresql: switch to makeBinaryWrapper
Date: Fri, 28 Feb 2025 18:12:52 +0000
Message-ID: <385859.patch.82e2064212d9@nixpkgs.nixlore.dev>
In-Reply-To: <385859@nixpkgs.nixlore.dev>
References: <385859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385859/commits/82e2064212d95ab00c0caa46e900e71f8fdb1bd3
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be slightly faster and since "postgres" is called for every
connection, it could theoretically make a difference with high
throughput.
---
 pkgs/servers/sql/postgresql/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 1361c3f8559f..b38083fcd599 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -36,7 +36,7 @@ let
       docbook_xml_dtd_45,
       flex,
       libxslt,
-      makeWrapper,
+      makeBinaryWrapper,
       pkg-config,
       removeReferencesTo,
 
@@ -229,7 +229,7 @@ let
           flex
           libxml2
           libxslt
-          makeWrapper
+          makeBinaryWrapper
           perl
           pkg-config
           removeReferencesTo
