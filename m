From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] voms: manually install config.h into include/voms
Date: Mon, 27 Nov 2023 10:57:32 +0000
Message-ID: <270400.patch.0273c4463405@nixpkgs.nixlore.dev>
In-Reply-To: <270400@nixpkgs.nixlore.dev>
References: <270400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270400/commits/0273c4463405e0a7b755e1ad47078730704e46f4
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/voms/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/tools/networking/voms/default.nix b/pkgs/tools/networking/voms/default.nix
index c0fc9279a490..214a9149c217 100644
--- a/pkgs/tools/networking/voms/default.nix
+++ b/pkgs/tools/networking/voms/default.nix
@@ -70,6 +70,17 @@ stdenv.mkDerivation (finalAttrs: {
     "--sysconfdir=${placeholder "out"}/etc"
   ];
 
+  # include/voms/voms_api.h surprisingly expects config.h
+  # presented in the same directory, which does't get installed
+  # automatically. Here we manually install it to workaround that.
+  # See https://github.com/italiangrid/voms/issues/123
+  postInstall = ''
+    mkdir -p "''${!outputDev}/include/voms"
+    if [[ ! -e "''${!outputDev}/include/voms/config.h" ]]; then
+      install -m 644 src/autogen/config.h "''${!outputDev}/include/voms"
+    fi
+  '';
+
   postFixup = lib.optionalString (externalEtc != null) ''
     moveToOutput etc "$etc"
     ln -s ${lib.escapeShellArg externalEtc} "$out/etc"
