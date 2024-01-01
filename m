From: "John Hao" <johnhaoallwood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] hyprprop: init at unstable-2024-01-15
Date: Mon, 01 Jan 2024 18:35:05 +0000
Message-ID: <278114.patch.ba31ae172dd7@nixpkgs.nixlore.dev>
In-Reply-To: <278114@nixpkgs.nixlore.dev>
References: <278114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278114/commits/ba31ae172dd7cb6980e5d01270fd9404a12da0a2
X-GitHub-Login: PacificViking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprprop/package.nix | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprprop/package.nix

diff --git a/pkgs/by-name/hy/hyprprop/package.nix b/pkgs/by-name/hy/hyprprop/package.nix
new file mode 100644
index 000000000000..51c0bdcede26
--- /dev/null
+++ b/pkgs/by-name/hy/hyprprop/package.nix
@@ -0,0 +1,50 @@
+{ fetchFromGitHub
+, socat
+, jq
+, lib
+, makeWrapper
+, slurp
+, stdenv
+, hyprland
+, hyprevents
+, bash
+}:
+
+stdenv.mkDerivation {
+  # pkill is a dependency here.. but its in PATH and its hyprevents (not hyprprop) that needs to access it...
+  pname = "hyprprop";
+  version = "unstable-2024-01-15";
+
+  src = fetchFromGitHub {
+    owner = "vilari-mickopf";
+    repo = "hyprprop";
+    rev = "46d12dbc002917917a79c59bcaefd5e2b3901898";
+    hash = "sha256-J3GM+o+kcp1rprWREJTSUbIPZheoPOu2wT43/GaO7oA=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ bash ];
+
+  dontBuild = true;
+  installPhase = ''
+    runHook preInstall
+
+    export PREFIX="$out"
+    make install
+
+    wrapProgram "$out/bin/hyprprop" \
+      --prefix PATH : "$out/bin:${lib.makeBinPath [ socat jq slurp hyprland hyprevents ]}"
+
+    runHook postInstall
+  '';
+  passthru.scriptName = "hyprprop";
+
+  meta = with lib; {
+    description = "xprop for Hyprland";
+    homepage = "https://github.com/vilari-mickopf/hyprprop";
+    maintainers = with maintainers; [ pacificviking ];
+    platforms = platforms.linux;
+    mainProgram = "hyprprop";
+  };
+}
