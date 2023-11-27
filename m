From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Revert "voms: manually install config.h into include/voms"
Date: Mon, 27 Nov 2023 10:57:34 +0000
Message-ID: <270400.patch.5b57e88fb74c@nixpkgs.nixlore.dev>
In-Reply-To: <270400@nixpkgs.nixlore.dev>
References: <270400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270400/commits/5b57e88fb74cafd46f8a5bc9196ad879cba34c73
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The regression that needs to install config.h into voms
$out/include/voms is fixed, and the fix is included in voms 2.1.0.

This reverts commit 1a6b7c425574ca0642892b589f49c08d48bc94f0.
---
 pkgs/tools/networking/voms/default.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/tools/networking/voms/default.nix b/pkgs/tools/networking/voms/default.nix
index 85d2817c137e..3f483da1cef5 100644
--- a/pkgs/tools/networking/voms/default.nix
+++ b/pkgs/tools/networking/voms/default.nix
@@ -70,17 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--sysconfdir=${placeholder "out"}/etc"
   ];
 
-  # include/voms/voms_api.h surprisingly expects config.h
-  # presented in the same directory, which does't get installed
-  # automatically. Here we manually install it to workaround that.
-  # See https://github.com/italiangrid/voms/issues/123
-  postInstall = ''
-    mkdir -p "''${!outputDev}/include/voms"
-    if [[ ! -e "''${!outputDev}/include/voms/config.h" ]]; then
-      install -m 644 src/autogen/config.h "''${!outputDev}/include/voms"
-    fi
-  '';
-
   postFixup = lib.optionalString (externalEtc != null) ''
     moveToOutput etc "$etc"
     ln -s ${lib.escapeShellArg externalEtc} "$out/etc"
