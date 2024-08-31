From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] home-assistant-custom-lovelace-modules.timer-bar-card: init at 1.30.2
Date: Sat, 31 Aug 2024 09:34:47 +0000
Message-ID: <338584.patch.1daa6e4e0571@nixpkgs.nixlore.dev>
In-Reply-To: <338584@nixpkgs.nixlore.dev>
References: <338584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338584/commits/1daa6e4e05718bb30cc92ab31837c7111c958200
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../timer-bar-card/default.nix                | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/default.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/default.nix
new file mode 100644
index 000000000000..f7ff7eb69425
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+}:
+
+buildNpmPackage rec {
+  pname = "timer-bar-card";
+  version = "1.30.2";
+
+  src = fetchFromGitHub {
+    owner = "rianadon";
+    repo = "timer-bar-card";
+    rev = "v${version}";
+    hash = "sha256-o1OIbA1tRlnbWJ/p/wAUpeDnz/Wzu+GmUammJ6VFxHc=";
+  };
+
+  npmDepsHash = "sha256-x1HbOt9HW+zJAhHEDy2V5eYyLv4e3OrUbnzqeJasSng=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp dist/timer-bar-card.js $out
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "timer-bar-card.js";
+
+  meta = with lib; {
+    description = "";
+    homepage = "https://github.com/rianadon/timer-bar-card";
+    license = licenses.mit;
+    maintainers = with maintainers; [ matthiasbeyer ];
+    platforms = platforms.all;
+  };
+}
