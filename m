From: "oo-infty" <oo-infty@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lx-music-sync-server: init at 2.1.2
Date: Tue, 14 May 2024 11:41:19 +0000
Message-ID: <311637.patch.f804f324486b@nixpkgs.nixlore.dev>
In-Reply-To: <311637@nixpkgs.nixlore.dev>
References: <311637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311637/commits/f804f324486b9b1c81f4746ac7d8f48b492705d5
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lx/lx-music-sync-server/package.nix       | 48 +++++++++++++++++++
 .../lx/lx-music-sync-server/wrapper.sh        | 11 +++++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/lx/lx-music-sync-server/package.nix
 create mode 100644 pkgs/by-name/lx/lx-music-sync-server/wrapper.sh

diff --git a/pkgs/by-name/lx/lx-music-sync-server/package.nix b/pkgs/by-name/lx/lx-music-sync-server/package.nix
new file mode 100644
index 000000000000..16158f1c8bd9
--- /dev/null
+++ b/pkgs/by-name/lx/lx-music-sync-server/package.nix
@@ -0,0 +1,48 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+, nodejs
+, bash
+, nix-update-script
+}:
+
+buildNpmPackage rec {
+  pname = "lx-music-sync-server";
+  version = "2.1.2";
+
+  src = fetchFromGitHub {
+    owner = "lyswhut";
+    repo = "lx-music-sync-server";
+    rev = "v${version}";
+    hash = "sha256-FRk7bY2ijlCgzbtN6yRHP2pFQYQsAYj7RxpHVU0IYQo=";
+  };
+
+  npmDepsHash = "sha256-04OYD/H/vnlQBgG9o6FZfPc0xHE1MLURlGeqtbvLTZc=";
+  makeCacheWritable = true;
+
+  buildInputs = [
+    nodejs
+    bash
+  ];
+
+  postInstall = ''
+    cp -r server $out/lib/node_modules/lx-music-sync-server
+    install -Dm0555 ${./wrapper.sh} $out/bin/lx-music-sync-server
+
+    substituteInPlace $out/bin/lx-music-sync-server \
+        --replace-fail "@@node@@" "${nodejs}/bin/node" \
+        --replace-fail "@@out@@" "$out"
+  '';
+
+  passthru.updateScript = nix-update-script {};
+
+  meta = {
+    description = "Data synchronization service of LX Music running on Node.js";
+    homepage = "https://github.com/lyswhut/lx-music-sync-server";
+    changelog = "https://github.com/lyswhut/lx-music-sync-server/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    mainProgram = "lx-music-sync-server";
+    maintainers = with lib.maintainers; [ oo-infty ];
+  };
+}
diff --git a/pkgs/by-name/lx/lx-music-sync-server/wrapper.sh b/pkgs/by-name/lx/lx-music-sync-server/wrapper.sh
new file mode 100644
index 000000000000..a5e92d3e0343
--- /dev/null
+++ b/pkgs/by-name/lx/lx-music-sync-server/wrapper.sh
@@ -0,0 +1,11 @@
+#! /usr/bin/env bash
+
+if [[ -z "$LOG_PATH" ]]; then
+    export LOG_PATH="/var/log/lx-music-sync-server"
+fi
+
+if [[ -z "$DATA_PATH" ]]; then
+    export DATA_PATH="/var/lib/lx-music-sync-server"
+fi
+
+@@node@@ @@out@@/lib/node_modules/lx-music-sync-server/index.js
