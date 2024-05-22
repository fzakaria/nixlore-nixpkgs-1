From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] fider-server: fix build
Date: Wed, 22 May 2024 15:52:01 +0000
Message-ID: <313713.patch.5e9e3f3600a0@nixpkgs.nixlore.dev>
In-Reply-To: <313713@nixpkgs.nixlore.dev>
References: <313713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313713/commits/5e9e3f3600a00be863415db942901270922b96ff
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fider/package.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fider/package.nix b/pkgs/by-name/fi/fider/package.nix
index bd5036dd32dd..784e3b1d1a37 100644
--- a/pkgs/by-name/fi/fider/package.nix
+++ b/pkgs/by-name/fi/fider/package.nix
@@ -27,6 +27,17 @@ let
       "-s"
       "-w"
     ];
+
+    doCheck = false; # It requires a bunch of things to be set, see `preCheck` below
+
+    # preCheck = ''
+    #   export JWT_SECRET=not_so_secret
+    #   export DATABASE_URL=sqlite://:memory:
+    #   export EMAIL_NOREPLY=email@example.com
+    #   export BASE_URL=http://127.0.0.1/
+    #   export EMAIL_SMTP_HOST=mailhog
+    #   export EMAIL_SMTP_PORT=1025
+    # '';
   };
 
   esbuild' = esbuild.override {
@@ -71,7 +82,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    ls -la ${server} ${frontend}
+
+    mkdir -p $out
+
+    cp -r ${server}/bin $out/
+    cp -r ${frontend}/lib $out/
+
     runHook postInstall
   '';
 
