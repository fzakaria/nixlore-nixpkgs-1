From: "Janik H." <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] homebox: init at 0.10.2
Date: Mon, 11 Dec 2023 20:59:49 +0000
Message-ID: <273639.patch.f4e687c3db95@nixpkgs.nixlore.dev>
In-Reply-To: <273639@nixpkgs.nixlore.dev>
References: <273639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273639/commits/f4e687c3db953fa42d692ef8f27459d0f2ea080a
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homebox/package.nix | 115 ++++++++++++++++++++++++++++
 1 file changed, 115 insertions(+)
 create mode 100644 pkgs/by-name/ho/homebox/package.nix

diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
new file mode 100644
index 000000000000..fd3b81bf5554
--- /dev/null
+++ b/pkgs/by-name/ho/homebox/package.nix
@@ -0,0 +1,115 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, stdenvNoCC
+, jq
+, moreutils
+, nodePackages
+, stdenv
+, esbuild
+}:
+let
+  pname = "homebox";
+  version = "0.10.2";
+
+  src = fetchFromGitHub {
+    owner = "hay-kot";
+    repo = "homebox";
+    rev = "v${version}";
+    hash = "sha256-pdX64V3M4PjcC2alzE5szDJXs1Zrk6wA6IID3/uqS3Q=";
+  };
+
+  pnpm-deps = stdenvNoCC.mkDerivation {
+    pname = "${pname}-pnpm-deps";
+    src = "${src}/frontend";
+    inherit version;
+
+    nativeBuildInputs = [
+      jq
+      moreutils
+      nodePackages.pnpm
+    ];
+
+    installPhase = ''
+      export HOME=$(mktemp -d)
+      pnpm config set store-dir $out
+      # use --ignore-script and --no-optional to avoid downloading binaries
+      # use --frozen-lockfile to avoid checking git deps
+      pnpm install --frozen-lockfile --no-optional --ignore-script
+
+      # Remove timestamp and sort the json files
+      rm -rf $out/v3/tmp
+      for f in $(find $out -name "*.json"); do
+        sed -i -E -e 's/"checkedAt":[0-9]+,//g' $f
+        jq --sort-keys . $f | sponge $f
+      done
+    '';
+
+    dontFixup = true;
+    outputHashMode = "recursive";
+    outputHash = "sha256-wVGDsVv7+tz0LITrtd3c9Bi4xfnS15fVcZGV3azcZDA=";
+  };
+
+  frontend = stdenv.mkDerivation {
+    pname = "${pname}-frontend";
+    src = "${src}/frontend";
+    inherit version;
+
+    nativeBuildInputs = [
+      nodePackages.pnpm
+    ];
+
+    ESBUILD_BINARY_PATH = "${lib.getExe (esbuild.override {
+      buildGoModule = args: buildGoModule (args // rec {
+        version = "0.17.19";
+        src = fetchFromGitHub {
+          owner = "evanw";
+          repo = "esbuild";
+          rev = "v${version}";
+          hash = "sha256-PLC7OJLSOiDq4OjvrdfCawZPfbfuZix4Waopzrj8qsU=";
+        };
+        vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
+      });
+    })}";
+
+    preBuild = ''
+      export HOME=$(mktemp -d)
+      pnpm config set store-dir ${pnpm-deps}
+      pnpm install --offline --frozen-lockfile --no-optional --ignore-script --shamefully-hoist
+
+      chmod -R +w ./node_modules
+      patchShebangs node_modules
+      NUXT_TELEMETRY_DISABLED=1 pnpm build
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mv .output $out
+
+      runHook postInstall
+    '';
+  };
+in
+buildGoModule {
+  inherit pname version;
+  src = "${src}/backend";
+
+  vendorHash = "sha256-cT6o39DjAVBtwW4qA8yQX3bWcnDs3DZgruJJVQVyy2w=";
+
+  passthru = { inherit frontend; };
+
+  preBuild = ''
+    mkdir -p app/api/static
+    cp -R ${frontend}/public app/api/static
+  '';
+
+  meta = with lib; {
+    description = "A inventory and organization system built for the Home User";
+    homepage = "https://hay-kot.github.io/homebox/";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ janik ];
+    mainProgram = "api";
+    platforms = platforms.all;
+  };
+}
