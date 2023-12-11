From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] logseq-webapp: init at 0.10.3
Date: Mon, 11 Dec 2023 12:21:39 +0000
Message-ID: <273532.patch.0b7212b0b795@nixpkgs.nixlore.dev>
In-Reply-To: <273532@nixpkgs.nixlore.dev>
References: <273532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273532/commits/0b7212b0b7951e1449de6efd22c1d94a1054ee49
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2405.section.md   |  2 ++
 pkgs/by-name/lo/logseq-webapp/package.nix     | 31 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/lo/logseq-webapp/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index a1d26f6a12f7..734fa90a311b 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -30,6 +30,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [ollama](https://ollama.ai), server for running large language models locally.
 
+- [logseq-webapp](ihttps://logseq.com), a privacy-first, open-source platform for knowledge management and collaboration. Available as [services.logseq-webapp](#opt-services.logseq-webapp.enable).
+
 - [Anki Sync Server](https://docs.ankiweb.net/sync-server.html), the official sync server built into recent versions of Anki. Available as [services.anki-sync-server](#opt-services.anki-sync-server.enable).
 The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been marked deprecated and will be dropped after 24.05 due to lack of maintenance of the anki-sync-server softwares.
 
diff --git a/pkgs/by-name/lo/logseq-webapp/package.nix b/pkgs/by-name/lo/logseq-webapp/package.nix
new file mode 100644
index 000000000000..b710fa68801f
--- /dev/null
+++ b/pkgs/by-name/lo/logseq-webapp/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "logseq-webapp";
+  version = "0.10.9";
+
+  src = fetchzip {
+    url = "https://github.com/logseq/logseq/releases/download/${version}/Logseq-linux-x64-${version}.zip";
+    hash = "sha256-Ebvue4MWMWdFQt4S5dc9U0vTVUKa+0a+4dE1eC2l6nQ=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/
+    cp -r resources/app/. $out/
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Local-first, non-linear, outliner notebook for organizing and sharing your personal knowledge base";
+    homepage = "https://github.com/logseq/logseq";
+    changelog = "https://github.com/logseq/logseq/releases/tag/${version}";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ onny ];
+    platforms = platforms.unix;
+  };
+}
