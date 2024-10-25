From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] postgresql16Packages.pg_ed25519: mark as broken on darwin
Date: Fri, 25 Oct 2024 19:11:31 +0000
Message-ID: <351253.patch.1b19f8df556d@nixpkgs.nixlore.dev>
In-Reply-To: <351253@nixpkgs.nixlore.dev>
References: <351253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351253/commits/1b19f8df556d9fd84b46218d0afed59c36844510
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on linux (JIT) as well.
---
 pkgs/servers/sql/postgresql/ext/pg_ed25519.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_ed25519.nix b/pkgs/servers/sql/postgresql/ext/pg_ed25519.nix
index 010f8f819da9..57bf1b62e15f 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_ed25519.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_ed25519.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.renzo ];
     platforms = postgresql.meta.platforms;
     license = licenses.mit;
+    # Broken on darwin and linux (JIT) with no upstream fix available.
+    broken = lib.versionAtLeast postgresql.version "16" && stdenv.cc.isClang;
   };
 }
 
