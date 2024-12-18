From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] nextcloud: add recognize app for nextcloud
Date: Wed, 18 Dec 2024 18:07:38 +0000
Message-ID: <366241.patch.6873d56cc7c3@nixpkgs.nixlore.dev>
In-Reply-To: <366241@nixpkgs.nixlore.dev>
References: <366241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366241/commits/6873d56cc7c3bb874f46068f03742986c777878c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e8e69b17b649a7de290b92f7896891666d5b7d17)
---
 .../nextcloud/packages/apps/recognize.nix     | 101 ++++++++++++++++++
 .../servers/nextcloud/packages/thirdparty.nix |   1 +
 2 files changed, 102 insertions(+)
 create mode 100644 pkgs/servers/nextcloud/packages/apps/recognize.nix

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
new file mode 100644
index 000000000000..4fd2e734fac3
--- /dev/null
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -0,0 +1,101 @@
+{
+  stdenv,
+  fetchurl,
+  lib,
+  nodejs,
+  python311,
+  util-linux,
+  ...
+}:
+stdenv.mkDerivation rec {
+  pname = "nextcloud-app-recognise";
+  version = "8.1.1";
+
+  srcs = [
+    (fetchurl {
+      inherit version;
+      url = "https://github.com/nextcloud/recognize/releases/download/v${version}/recognize-${version}.tar.gz";
+      hash = "sha256-RIa2HzX2hfgS7KHGGBsxEdUCqDqXeAs3Xi288qA1gU4=";
+    })
+
+    (fetchurl {
+      inherit version;
+      url = "https://github.com/nextcloud/recognize/archive/refs/tags/v${version}.tar.gz";
+      hash = "sha256-op1Fdm40d8V6V+rfne0ECr60xRjBYrBPrCD3kaNeFfY=";
+    })
+    (fetchurl {
+      inherit version;
+      url = "https://storage.googleapis.com/tensorflow/libtensorflow/libtensorflow-cpu-linux-x86_64-2.9.1.tar.gz";
+      hash = "sha256-f1ENJUbj214QsdEZRjaJAD1YeEKJKtPJW8pRz4KCAXM=";
+    })
+
+  ];
+
+  unpackPhase = ''
+    # Merge the app and the models from github
+    tar -xzpf "${builtins.elemAt srcs 0}" recognize;
+    tar -xzpf "${builtins.elemAt srcs 1}" recognize-${version}/models;
+    mv recognize-${version}/models recognize
+
+    # Place the tensorflow lib at the right place for building
+    cd recognize/node_modules/@tensorflow/tfjs-node/deps
+    tar -xzpf "${builtins.elemAt srcs 2}"
+    cd -
+  '';
+
+  patchPhase = ''
+    #hardcode node
+    sed -i "/'node_binary'/s:'""':'Nix Controled':" recognize/lib/Service/SettingsService.php
+
+    substituteInPlace recognize/lib/**/*.php \
+      --replace-quiet "\$this->settingsService->getSetting('node_binary')" "'${nodejs}/bin/node'"
+
+    substituteInPlace recognize/lib/**/*.php \
+      --replace-quiet "\$this->config->getAppValueString('node_binary', '""')" "'${nodejs}/bin/node'"
+
+    substituteInPlace recognize/lib/**/*.php \
+      --replace-quiet "\$this->config->getAppValueString('node_binary')" "'${nodejs}/bin/node'"
+
+    # Skip trying to install it... (less warnings in the log)
+    sed  -i '/public function run/areturn ; //skip' recognize/lib/Migration/InstallDeps.php
+  '';
+
+  buildInputs = [
+    nodejs
+    nodejs.pkgs.node-pre-gyp
+    nodejs.pkgs.node-gyp
+    python311
+    util-linux
+  ];
+  buildPhase = ''
+    cd recognize
+
+    # Install tfjs dependency
+    export CPPFLAGS="-I${nodejs}/include/node -Ideps/include"
+    cd node_modules/@tensorflow/tfjs-node
+    node-pre-gyp install --prefer-offline --build-from-source --nodedir=${nodejs}/include/node
+    cd -
+
+    # Test tfjs returns exit code 0
+    ${nodejs}/bin/node src/test_libtensorflow.js
+    cd ..
+  '';
+  installPhase = ''
+    approot="$(dirname $(dirname $(find -path '*/appinfo/info.xml' | head -n 1)))"
+    if [ -d "$approot" ];
+    then
+      mv "$approot/" $out
+      chmod -R a-w $out
+    fi
+  '';
+
+  meta = with lib; {
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ beardhatcode ];
+    longDescription = ''
+      Nextcloud app that does Smart media tagging and face recognition with on-premises machine learning models.
+      This app goes through your media collection and adds fitting tags, automatically categorizing your photos and music.
+    '';
+    homepage = "https://apps.nextcloud.com/apps/recognize";
+  };
+}
diff --git a/pkgs/servers/nextcloud/packages/thirdparty.nix b/pkgs/servers/nextcloud/packages/thirdparty.nix
index bcf151bc93f0..08b4de657527 100644
--- a/pkgs/servers/nextcloud/packages/thirdparty.nix
+++ b/pkgs/servers/nextcloud/packages/thirdparty.nix
@@ -6,6 +6,7 @@ _:
     self: super: {
 
       hmr_enabler = callPackage ./apps/hmr_enabler.nix { };
+      recognize = callPackage ./apps/recognize.nix { };
 
     }
   );
