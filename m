From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ts3client-pluginsdk: init at 26
Date: Sun, 21 Apr 2024 22:11:08 +0000
Message-ID: <305852.patch.eff542ee6fbf@nixpkgs.nixlore.dev>
In-Reply-To: <305852@nixpkgs.nixlore.dev>
References: <305852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305852/commits/eff542ee6fbfb4a7bd1dadd88fee6a277b116ca8
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../te/teamspeak-pluginsdk/package.nix        | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/te/teamspeak-pluginsdk/package.nix

diff --git a/pkgs/by-name/te/teamspeak-pluginsdk/package.nix b/pkgs/by-name/te/teamspeak-pluginsdk/package.nix
new file mode 100644
index 000000000000..232e74fd7c4c
--- /dev/null
+++ b/pkgs/by-name/te/teamspeak-pluginsdk/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  teamspeak_client,
+
+  version ? "26",
+  hash ? "sha256-oXyOqje4x79ymkG3YoS4zb25R2+HaYiUDwpZnUErag4=",
+}:
+
+let
+  pname = "ts3client-pluginsdk";
+in
+
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "teamspeak";
+    repo = pname;
+    rev = version;
+    inherit hash;
+  };
+
+  outputs = [ "dev" "ts3_plugin" "out" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $dev $out
+    cp -a $src/include/ $dev/include/
+
+    # This is a test plugin built to verify that the SDK works
+    install ts3_plugin.so -Dt $test_plugin/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "TeamSpeak 3 Client Plugin SDK and example plugin (available in the `ts3_plugin` output)";
+    license = lib.licenses.unfree; # Copyright © TeamSpeak Systems GmbH. All rights reserved.
+    inherit (teamspeak_client.meta) platforms; # Doesn't make sense to use anywhere else.
+    maintainers = with lib.maintainers; [ atemu ];
+  };
+}
