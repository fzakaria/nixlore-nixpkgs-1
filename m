From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] intel-oneapi-{base,hpc}kit: drop /opt/intel/oneapi path prefix
Date: Sun, 13 Jul 2025 19:39:26 +0000
Message-ID: <424900.patch.b5d2e053c7a5@nixpkgs.nixlore.dev>
In-Reply-To: <424900@nixpkgs.nixlore.dev>
References: <424900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424900/commits/b5d2e053c7a5d5bf9b11a825508b212b3d0ba004
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-oneapi-basekit/installer.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/intel-oneapi-basekit/installer.nix b/pkgs/by-name/in/intel-oneapi-basekit/installer.nix
index 901ba4276ba8..36797fab7ee4 100644
--- a/pkgs/by-name/in/intel-oneapi-basekit/installer.nix
+++ b/pkgs/by-name/in/intel-oneapi-basekit/installer.nix
@@ -265,15 +265,14 @@ let
                   --components "$COMPONENTS" \
                   --log-dir ./log \
                   --ignore-errors \
-                  --install-dir $OUT \
+                  --install-dir $out \
               '';
             in
             ''
               runHook preInstall
 
-              export OUT=$out/opt/intel/oneapi
               export COMPONENTS=${components_string}
-              mkdir -p $OUT
+              mkdir -p $out
               ${fhs}/bin/oneapi-installer-fhs-env -- ${install}
 
               runHook postInstall
