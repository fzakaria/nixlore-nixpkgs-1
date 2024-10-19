From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] autoraise: init at 5.3
Date: Sat, 19 Oct 2024 13:22:55 +0000
Message-ID: <349777.patch.59a6d9a2ceec@nixpkgs.nixlore.dev>
In-Reply-To: <349777@nixpkgs.nixlore.dev>
References: <349777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349777/commits/59a6d9a2ceec524a240f237f24bffe46aa7cb449
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autoraise/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/au/autoraise/package.nix

diff --git a/pkgs/by-name/au/autoraise/package.nix b/pkgs/by-name/au/autoraise/package.nix
new file mode 100644
index 000000000000..580f2ed46b44
--- /dev/null
+++ b/pkgs/by-name/au/autoraise/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  darwin,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "autoraise";
+  version = "5.3";
+
+  src = fetchFromGitHub {
+    owner = "sbmpost";
+    repo = "AutoRaise";
+    rev = "v${version}";
+    hash = "sha256-OsvmNHpQ46+cWkR4Nz/9oIgSFSWLfCwZnAnRKRiNm5E=";
+  };
+
+  buildInputs = with darwin.apple_sdk.frameworks; [
+    AppKit
+    SkyLight
+  ];
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+    $CXX -std=c++03 -fobjc-arc -D"NS_FORMAT_ARGUMENT(A)=" -D"SKYLIGHT_AVAILABLE=1" -o AutoRaise AutoRaise.mm -framework AppKit -framework SkyLight
+    bash create-app-bundle.sh
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications $out/bin
+    mv AutoRaise.app $out/Applications/AutoRaise.app
+    ln -s $out/Applications/AutoRaise.app/Contents/MacOS/AutoRaise $out/bin/autoraise
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "AutoRaise (and focus) a window when hovering over it with the mouse";
+    homepage = "https://github.com/sbmpost/AutoRaise";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ nickhu ];
+    mainProgram = "autoraise";
+    platforms = platforms.darwin;
+  };
+}
