From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] postgresql: enable strictDeps
Date: Sun, 29 Sep 2024 13:02:51 +0000
Message-ID: <345289.patch.445371f309a6@nixpkgs.nixlore.dev>
In-Reply-To: <345289@nixpkgs.nixlore.dev>
References: <345289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345289/commits/445371f309a62e9107ad78fb3c65fff768efb43c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 79111b589938..a2826aa012f7 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -149,6 +149,8 @@ let
       ];
     };
 
+    strictDeps = true;
+
     buildInputs = [
       zlib
       readline
@@ -171,6 +173,7 @@ let
       ++ lib.optionals nlsSupport [ gettext ];
 
     nativeBuildInputs = [
+      libxml2
       makeWrapper
       pkg-config
       removeReferencesTo
