From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aaaaxy: migrate to by-name
Date: Mon, 11 Dec 2023 22:20:50 +0000
Message-ID: <273653.patch.56583f0ac1fa@nixpkgs.nixlore.dev>
In-Reply-To: <273653@nixpkgs.nixlore.dev>
References: <273653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273653/commits/56583f0ac1faf524bb9302d4a0f56748aa662175
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aa/aaaaxy/package.nix | 96 ++++++++++++++++++++++++++++++
 pkgs/games/aaaaxy/default.nix      | 96 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 -
 3 files changed, 96 insertions(+), 98 deletions(-)
 create mode 100644 pkgs/by-name/aa/aaaaxy/package.nix
 delete mode 100644 pkgs/games/aaaaxy/default.nix

diff --git a/pkgs/by-name/aa/aaaaxy/package.nix b/pkgs/by-name/aa/aaaaxy/package.nix
new file mode 100644
index 000000000000..3a5a0ecbbd09
--- /dev/null
+++ b/pkgs/by-name/aa/aaaaxy/package.nix
@@ -0,0 +1,96 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+, alsa-lib
+, libglvnd
+, libX11
+, libXcursor
+, libXext
+, libXi
+, libXinerama
+, libXrandr
+, libXxf86vm
+, go-licenses
+, pkg-config
+, zip
+, advancecomp
+, nixosTests
+}:
+
+buildGoModule rec {
+  pname = "aaaaxy";
+  version = "1.4.101";
+
+  src = fetchFromGitHub {
+    owner = "divVerent";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-Eg8RvViTPqlVmvUX3k+/ph4YYU7xfFQY1Gs/e1at6No=";
+    fetchSubmodules = true;
+  };
+
+  vendorHash = "sha256-Qd5ytSrW42pDzKt9xg3hWD9rWFvQi1PPYF+m56+/cHE=";
+
+  buildInputs = [
+    alsa-lib
+    libglvnd
+    libX11 libXcursor libXext libXi libXinerama libXrandr
+    libXxf86vm
+  ];
+
+  nativeBuildInputs = [
+    go-licenses
+    pkg-config
+    zip
+    advancecomp
+  ];
+
+  outputs = [ "out" "testing_infra" ];
+
+  postPatch = ''
+    # Without patching, "go run" fails with the error message:
+    # package github.com/google/go-licenses: no Go files in /build/source/vendor/github.com/google/go-licenses
+    substituteInPlace scripts/build-licenses.sh --replace \
+      '$GO run ''${GO_FLAGS} github.com/google/go-licenses' 'go-licenses'
+
+    patchShebangs scripts/
+    substituteInPlace scripts/regression-test-demo.sh \
+      --replace 'sh scripts/run-timedemo.sh' "$testing_infra/scripts/run-timedemo.sh"
+  '';
+
+  makeFlags = [
+    "BUILDTYPE=release"
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    AAAAXY_BUILD_USE_VERSION_FILE=true make $makeFlags
+    runHook postBuild
+  '';
+
+  postInstall = ''
+    install -Dm755 'aaaaxy' -t "$out/bin/"
+    install -Dm444 'aaaaxy.svg' -t "$out/share/icons/hicolor/scalable/apps/"
+    install -Dm644 'aaaaxy.png' -t "$out/share/icons/hicolor/128x128/apps/"
+    install -Dm644 'aaaaxy.desktop' -t "$out/share/applications/"
+    install -Dm644 'io.github.divverent.aaaaxy.metainfo.xml' -t "$out/share/metainfo/"
+
+    install -Dm755 'scripts/run-timedemo.sh' -t "$testing_infra/scripts/"
+    install -Dm755 'scripts/regression-test-demo.sh' -t "$testing_infra/scripts/"
+    install -Dm644 'assets/demos/benchmark.dem' -t "$testing_infra/assets/demos/"
+  '';
+
+  passthru.tests = {
+    aaaaxy = nixosTests.aaaaxy;
+  };
+
+  strictDeps = true;
+
+  meta = with lib; {
+    description = "A nonlinear 2D puzzle platformer taking place in impossible spaces";
+    homepage = "https://divverent.github.io/aaaaxy/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ Luflosi ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/games/aaaaxy/default.nix b/pkgs/games/aaaaxy/default.nix
deleted file mode 100644
index 3a5a0ecbbd09..000000000000
--- a/pkgs/games/aaaaxy/default.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildGoModule
-, alsa-lib
-, libglvnd
-, libX11
-, libXcursor
-, libXext
-, libXi
-, libXinerama
-, libXrandr
-, libXxf86vm
-, go-licenses
-, pkg-config
-, zip
-, advancecomp
-, nixosTests
-}:
-
-buildGoModule rec {
-  pname = "aaaaxy";
-  version = "1.4.101";
-
-  src = fetchFromGitHub {
-    owner = "divVerent";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-Eg8RvViTPqlVmvUX3k+/ph4YYU7xfFQY1Gs/e1at6No=";
-    fetchSubmodules = true;
-  };
-
-  vendorHash = "sha256-Qd5ytSrW42pDzKt9xg3hWD9rWFvQi1PPYF+m56+/cHE=";
-
-  buildInputs = [
-    alsa-lib
-    libglvnd
-    libX11 libXcursor libXext libXi libXinerama libXrandr
-    libXxf86vm
-  ];
-
-  nativeBuildInputs = [
-    go-licenses
-    pkg-config
-    zip
-    advancecomp
-  ];
-
-  outputs = [ "out" "testing_infra" ];
-
-  postPatch = ''
-    # Without patching, "go run" fails with the error message:
-    # package github.com/google/go-licenses: no Go files in /build/source/vendor/github.com/google/go-licenses
-    substituteInPlace scripts/build-licenses.sh --replace \
-      '$GO run ''${GO_FLAGS} github.com/google/go-licenses' 'go-licenses'
-
-    patchShebangs scripts/
-    substituteInPlace scripts/regression-test-demo.sh \
-      --replace 'sh scripts/run-timedemo.sh' "$testing_infra/scripts/run-timedemo.sh"
-  '';
-
-  makeFlags = [
-    "BUILDTYPE=release"
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-    AAAAXY_BUILD_USE_VERSION_FILE=true make $makeFlags
-    runHook postBuild
-  '';
-
-  postInstall = ''
-    install -Dm755 'aaaaxy' -t "$out/bin/"
-    install -Dm444 'aaaaxy.svg' -t "$out/share/icons/hicolor/scalable/apps/"
-    install -Dm644 'aaaaxy.png' -t "$out/share/icons/hicolor/128x128/apps/"
-    install -Dm644 'aaaaxy.desktop' -t "$out/share/applications/"
-    install -Dm644 'io.github.divverent.aaaaxy.metainfo.xml' -t "$out/share/metainfo/"
-
-    install -Dm755 'scripts/run-timedemo.sh' -t "$testing_infra/scripts/"
-    install -Dm755 'scripts/regression-test-demo.sh' -t "$testing_infra/scripts/"
-    install -Dm644 'assets/demos/benchmark.dem' -t "$testing_infra/assets/demos/"
-  '';
-
-  passthru.tests = {
-    aaaaxy = nixosTests.aaaaxy;
-  };
-
-  strictDeps = true;
-
-  meta = with lib; {
-    description = "A nonlinear 2D puzzle platformer taking place in impossible spaces";
-    homepage = "https://divverent.github.io/aaaaxy/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ Luflosi ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea0977e6f527..2628d7d0a1be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37322,8 +37322,6 @@ with pkgs;
 
   _90secondportraits = callPackage ../games/90secondportraits { love = love_0_10; };
 
-  aaaaxy = callPackage ../games/aaaaxy { };
-
   ace-of-penguins = callPackage ../games/ace-of-penguins { };
 
   among-sus = callPackage ../games/among-sus { };
