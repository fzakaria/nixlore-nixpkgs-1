From: "John Hao" <johnhaoallwood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] hyprevents: init at unstable-2024-01-15
Date: Mon, 01 Jan 2024 18:35:04 +0000
Message-ID: <278114.patch.20e4f9e92b07@nixpkgs.nixlore.dev>
In-Reply-To: <278114@nixpkgs.nixlore.dev>
References: <278114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278114/commits/20e4f9e92b072812d40dcc28f8a5a48f5b15dcdb
X-GitHub-Login: PacificViking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprevents/package.nix | 45 ++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprevents/package.nix

diff --git a/pkgs/by-name/hy/hyprevents/package.nix b/pkgs/by-name/hy/hyprevents/package.nix
new file mode 100644
index 000000000000..1f54a53101e6
--- /dev/null
+++ b/pkgs/by-name/hy/hyprevents/package.nix
@@ -0,0 +1,45 @@
+{ fetchFromGitHub
+, lib
+, makeWrapper
+, stdenv
+, hyprland
+, bash
+}:
+
+stdenv.mkDerivation {
+  pname = "hyprevents";
+  version = "unstable-2024-01-15";
+
+  src = fetchFromGitHub {
+    owner = "vilari-mickopf";
+    repo = "hyprevents";
+    rev = "09b54e782bfe04dc29a01238e559822afdb23d94";
+    hash = "sha256-YlTPZK2tbY9MowtKV387o7GGaTchUFN2KpOJKi9zKcI=";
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
+    wrapProgram "$out/bin/hyprevents" \
+      --prefix PATH : "$out/bin:${lib.makeBinPath [ hyprland ]}"
+
+    runHook postInstall
+  '';
+  passthru.scriptName = "hyprevents";
+
+  meta = with lib; {
+    description = "Invoke shell functions in response to Hyprland socket2 events. Forked from hyprwm";
+    homepage = "https://github.com/vilari-mickopf/hyprevents";
+    maintainers = with maintainers; [ pacificviking ];
+    platforms = platforms.linux;
+    mainProgram = "hyprevents";
+  };
+}
