From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notonoto: init at 0.0.3
Date: Sun, 10 Nov 2024 21:02:20 +0000
Message-ID: <355067.patch.fe095ccfeceb@nixpkgs.nixlore.dev>
In-Reply-To: <355067@nixpkgs.nixlore.dev>
References: <355067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355067/commits/fe095ccfeceb2c8de2c7e712e6dc88ccc00ac628
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notonoto/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/no/notonoto/package.nix

diff --git a/pkgs/by-name/no/notonoto/package.nix b/pkgs/by-name/no/notonoto/package.nix
new file mode 100644
index 000000000000..37f953baf87a
--- /dev/null
+++ b/pkgs/by-name/no/notonoto/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+}:
+stdenvNoCC.mkDerivation rec {
+  pname = "notonoto";
+  version = "0.0.3";
+
+  src = fetchFromGitHub {
+    owner = "yuru7";
+    repo = "NOTONOTO";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-1dbx4yC8gL41OEAE/LNDyoDb4xhAwV5h8oRmdlPULUo=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    find . -name '*.ttf' -exec install -m444 -Dt $out/share/fonts/notonoto {} \;
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Programming font that combines Noto Sans Mono and Noto Sans JP";
+    homepage = "https://github.com/yuru7/NOTONOTO";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "notonoto";
+  };
+
+}
