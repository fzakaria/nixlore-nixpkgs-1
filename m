From: "Peter Kling" <peter.kling@uni-hamburg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] better names for involved nix store paths
Date: Thu, 11 Jul 2024 09:52:29 +0000
Message-ID: <326272.patch.e6e55fbe78f0@nixpkgs.nixlore.dev>
In-Reply-To: <326272@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272/commits/e6e55fbe78f041f716c869d3a10be68af9cabef2
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
index 449f7aba3702..842f803c0af0 100644
--- a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
+++ b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
@@ -31,9 +31,9 @@ let
     inherit version;
 
     src = builtins.path {
-      name = "${pname}-source";
+      name = "${pname}-wrapper-lib-source";
       path = ./.;
-      filter = (path: type: baseNameOf path == wrapperLibSource);
+      filter = path: type: baseNameOf path == wrapperLibSource;
     };
 
     postPatch = ''
