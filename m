From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] postgresql16Packages.smlar: mark as broken on darwin
Date: Fri, 25 Oct 2024 19:11:32 +0000
Message-ID: <351253.patch.9789c756bff1@nixpkgs.nixlore.dev>
In-Reply-To: <351253@nixpkgs.nixlore.dev>
References: <351253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351253/commits/9789c756bff1b923a5c1e420c4fd251896bb8e26
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on linux (JIT) as well.
---
 pkgs/servers/sql/postgresql/ext/smlar.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/smlar.nix b/pkgs/servers/sql/postgresql/ext/smlar.nix
index 12fdd79cc8f4..4188c3b9c99a 100644
--- a/pkgs/servers/sql/postgresql/ext/smlar.nix
+++ b/pkgs/servers/sql/postgresql/ext/smlar.nix
@@ -26,5 +26,7 @@ stdenv.mkDerivation rec {
     platforms = postgresql.meta.platforms;
     license = licenses.bsd2;
     maintainers = [ ];
+    # Broken on darwin and linux (JIT) with no upstream fix available.
+    broken = lib.versionAtLeast postgresql.version "16" && stdenv.cc.isClang;
   };
 }
