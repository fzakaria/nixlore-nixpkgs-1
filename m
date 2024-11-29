From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gswatcher: init at 1.7.1
Date: Fri, 29 Nov 2024 10:19:24 +0000
Message-ID: <359789.c2507504087@nixpkgs.nixlore.dev>
In-Reply-To: <359789@nixpkgs.nixlore.dev>
References: <359789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359789#issuecomment-2507504087
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/pkgs/by-name/gs/gswatcher/package.nix b/pkgs/by-name/gs/gswatcher/package.nix
index e932c14f04f0..380345fa49ae 100644
--- a/pkgs/by-name/gs/gswatcher/package.nix
+++ b/pkgs/by-name/gs/gswatcher/package.nix
@@ -16,6 +16,7 @@
   libgee,
   lua5_4,
   geoip,
+  geolite-legacy,
 
   versionCheckHook,
   nix-update-script,
@@ -52,6 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  postInstall = ''
+    ln -s ${geolite-legacy}/share/GeoIP $out/share/GeoIP
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {

```
