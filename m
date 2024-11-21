From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] omnom: don't wrap binary or patch config
Date: Thu, 21 Nov 2024 09:10:47 +0000
Message-ID: <357835.patch.f7729271c847@nixpkgs.nixlore.dev>
In-Reply-To: <357835@nixpkgs.nixlore.dev>
References: <357835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357835/commits/f7729271c847d3fd4b96fda10855aa46c8aa4721
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is better handled using a service.
---
 pkgs/by-name/om/omnom/package.nix | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/om/omnom/package.nix b/pkgs/by-name/om/omnom/package.nix
index 2006eaaec624..da1a126a4759 100644
--- a/pkgs/by-name/om/omnom/package.nix
+++ b/pkgs/by-name/om/omnom/package.nix
@@ -32,17 +32,6 @@ buildGoModule rec {
     "-w"
   ];
 
-  postPatch = ''
-    # For the default config to work, we have to put `static/data` and
-    # `db.sqlite3` in a temporary directory since they need to be writeable.
-    #
-    # NOTE: Currently, `static/data` only holds the snapshots directory.
-    substituteInPlace config.yml_sample \
-      --replace-fail 'root: "./static/data"' 'root: "/tmp/omnom/static/data"' \
-      --replace-fail 'connection: "./db.sqlite3"' 'connection: "/tmp/omnom/db.sqlite3"' \
-      --replace-fail 'debug: true' 'debug: false'
-  '';
-
   postBuild =
     let
       omnom-addons = buildNpmPackage {
@@ -79,12 +68,10 @@ buildGoModule rec {
     '';
 
   postInstall = ''
-    mkdir -p $out/share
-    cp -r config.yml_sample static templates $out/share
+    mkdir -p $out/share/examples
 
-    wrapProgram $out/bin/omnom \
-      --chdir $out/share \
-      --set-default GIN_MODE release
+    cp -r static templates $out/share
+    cp config.yml_sample $out/share/examples/config.yml
   '';
 
   meta = {
