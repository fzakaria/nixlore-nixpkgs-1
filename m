From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qdiskinfo: add passthru.updateScript
Date: Thu, 15 May 2025 11:19:39 +0000
Message-ID: <407327.patch.87e7461c7c29@nixpkgs.nixlore.dev>
In-Reply-To: <407327@nixpkgs.nixlore.dev>
References: <407327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407327/commits/87e7461c7c295360244141a0f06e113e7ed127c2
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdiskinfo/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qd/qdiskinfo/package.nix b/pkgs/by-name/qd/qdiskinfo/package.nix
index 41b65f3a8d24..a102d6efe50e 100644
--- a/pkgs/by-name/qd/qdiskinfo/package.nix
+++ b/pkgs/by-name/qd/qdiskinfo/package.nix
@@ -8,6 +8,7 @@
   qt6,
   qdiskinfo,
   themeBundle ? null,
+  unstableGitUpdater,
 }:
 
 let
@@ -103,6 +104,7 @@ stdenv.mkDerivation {
         themeName: themeBundle:
         (qdiskinfo.override { inherit themeBundle; }).overrideAttrs { pname = "qdiskinfo-${themeName}"; }
       );
+      updateScript = unstableGitUpdater { };
     };
 
   meta = {
