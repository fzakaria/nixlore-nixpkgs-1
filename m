From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-web: passthru conf to allow extending it via modules without discarding already set config
Date: Mon, 11 Nov 2024 15:38:34 +0000
Message-ID: <355225.patch.c479e5b604d1@nixpkgs.nixlore.dev>
In-Reply-To: <355225@nixpkgs.nixlore.dev>
References: <355225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355225/commits/c479e5b604d14877515ad77cceeb1d0cac1adff5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/element/element-web-wrapper.nix        | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/element/element-web-wrapper.nix b/pkgs/applications/networking/instant-messengers/element/element-web-wrapper.nix
index c9a143ecb49e..e6dc8fb84c7d 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-web-wrapper.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-web-wrapper.nix
@@ -23,4 +23,8 @@ stdenv.mkDerivation rec {
 
     runHook postInstall
   '';
+
+  passthru = {
+    inherit conf;
+  };
 }
