From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cosmic-ext-extra-sessions: init at 0-unstable-2025-04-02
Date: Wed, 02 Apr 2025 22:47:55 +0000
Message-ID: <395615.patch.d5c0cb210617@nixpkgs.nixlore.dev>
In-Reply-To: <395615@nixpkgs.nixlore.dev>
References: <395615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395615/commits/d5c0cb2106175a4fe38f11110a3b05d8d5d48a3d
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/cosmic-ext-extra-sessions/package.nix  | 113 ++++++++++++++++++
 1 file changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix

diff --git a/pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix b/pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix
new file mode 100644
index 000000000000..617a285e7eb2
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  symlinkJoin,
+  cosmic-ext-alternative-startup,
+  cosmic-session,
+  dbus,
+  nix-update-script,
+}:
+let
+  version = "0-unstable-2025-04-02";
+
+  src = fetchFromGitHub {
+    owner = "Drakulix";
+    repo = "cosmic-ext-extra-sessions";
+    rev = "66e065728d81eab86171e542dad08fb628c88494";
+    hash = "sha256-6JiWdBry63NrnmK3mt9gGSDAcyx/f6L5QsIgZSUakQI=";
+  };
+
+  makeSession =
+    {
+      compositorName ? lib.toSentenceCase name,
+      name,
+    }:
+    let
+      pname = "cosmic-ext-${name}";
+      desktopFile = "${pname}.desktop";
+      sessionCommand = "start-${pname}";
+    in
+    stdenv.mkDerivation {
+      inherit pname src version;
+
+      postPatch = ''
+        substituteInPlace ${name}/${desktopFile} \
+          --replace-fail "/usr/${
+            lib.optionalString (name == "niri") "local/"
+          }bin/${sessionCommand}" "${placeholder "out"}/bin/${sessionCommand}"
+
+        substituteInPlace ${name}/${sessionCommand} \
+          --replace-fail '/usr/bin/dbus-run-session' '${lib.getExe' dbus "dbus-run-session"}' \
+          --replace-fail "/usr/bin/cosmic-session" "${lib.getExe cosmic-session}"
+
+        ${lib.optionalString (name == "sway") ''
+            substituteInPlace ${name}/${sessionCommand} \
+              --replace-fail "/etc/sway/config-cosmic" "${placeholder "out"}/etc/sway/config-cosmic"
+
+          substituteInPlace ${name}/config-cosmic \
+            --replace-fail '/usr/bin/cosmic-ext-alternative-startup' '${lib.getExe cosmic-ext-alternative-startup}'
+        ''}
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        install -Dm644 ${name}/${desktopFile} $out/share/wayland-sessions/${desktopFile}
+        install -Dm755 ${name}/${sessionCommand} $out/bin/${sessionCommand}
+
+        ${lib.optionalString (name == "sway") ''
+          install -Dm644 ${name}/config-cosmic $out/etc/sway/config-cosmic
+        ''}
+
+        runHook postInstall
+      '';
+
+      passthru.providedSessions = [ "cosmic-ext-${name}" ];
+
+      meta = {
+        description = "Unofficial ${compositorName} alternative session for COSMIC Desktop";
+        homepage = "https://github.com/Drakulix/cosmic-ext-extra-sessions";
+        license = lib.licenses.gpl3Only;
+        mainProgram = sessionCommand;
+        maintainers = [ lib.maintainers.HeitorAugustoLN ];
+        platforms = lib.platforms.linux;
+      };
+    };
+
+  sessions = {
+    miracle = makeSession { name = "miracle"; };
+    niri = makeSession { name = "niri"; };
+    sway = makeSession { name = "sway"; };
+  };
+in
+symlinkJoin {
+  pname = "cosmic-ext-extra-sessions";
+  inherit version;
+
+  paths = builtins.attrValues sessions;
+
+  passthru = sessions // {
+    inherit makeSession;
+
+    providedSessions = lib.pipe sessions [
+      (lib.mapAttrsToList (_: pkg: pkg.passthru.providedSessions))
+      lib.flatten
+    ];
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version"
+        "branch=HEAD"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Unofficial alternative sessions for COSMIC Desktop";
+    homepage = "https://github.com/Drakulix/cosmic-ext-extra-sessions";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.HeitorAugustoLN ];
+    platforms = lib.platforms.linux;
+  };
+}
