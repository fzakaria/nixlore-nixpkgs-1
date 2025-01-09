From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-evtag: init at 2022.1
Date: Thu, 09 Jan 2025 09:00:41 +0000
Message-ID: <372317.patch.adeea29b368b@nixpkgs.nixlore.dev>
In-Reply-To: <372317@nixpkgs.nixlore.dev>
References: <372317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372317/commits/adeea29b368bdfc377527d84d898bedfa615e2e8
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cgwalters/git-evtag

This is used for tagging GNOME releases:
https://handbook.gnome.org/maintainers/making-a-release.html#tagging-as-the-signal-for-the-release
---
 pkgs/by-name/gi/git-evtag/package.nix | 64 +++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-evtag/package.nix

diff --git a/pkgs/by-name/gi/git-evtag/package.nix b/pkgs/by-name/gi/git-evtag/package.nix
new file mode 100644
index 000000000000..726e0c54b770
--- /dev/null
+++ b/pkgs/by-name/gi/git-evtag/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  libxslt,
+  docbook-xsl-nons,
+  docbook_xml_dtd_42,
+  glib,
+  libgit2,
+  gitUpdater,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "git-evtag";
+  version = "2022.1";
+
+  src = fetchFromGitHub {
+    owner = "cgwalters";
+    repo = "git-evtag";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-+nGPfISDpf2YMeCtPgaOOwzYijTPGRVCzT+74sGZ3JY=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    # Man page
+    libxslt
+    docbook-xsl-nons
+    docbook_xml_dtd_42
+  ];
+
+  buildInputs = [
+    glib
+    libgit2
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = "--version";
+
+  passthru = {
+    updateScript = gitUpdater { };
+  };
+
+  meta = {
+    description = "Extended verification for git tags";
+    homepage = "https://github.com/cgwalters/git-evtag";
+    changelog = "https://github.com/cgwalters/git-evtag/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [ jtojnar ];
+    mainProgram = "git-evtag";
+    platforms = lib.platforms.unix;
+  };
+})
