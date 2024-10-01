From: "meanwhile131" <51206659+meanwhile131@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wxedid: init at v0.0.33
Date: Tue, 01 Oct 2024 13:58:58 +0000
Message-ID: <345711.patch.3fc24ecf34df@nixpkgs.nixlore.dev>
In-Reply-To: <345711@nixpkgs.nixlore.dev>
References: <345711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345711/commits/3fc24ecf34df7b65a8f2545b6bc2cb8d0843e740
X-GitHub-Login: meanwhile131
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxedid/package.nix | 34 ++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/wx/wxedid/package.nix

diff --git a/pkgs/by-name/wx/wxedid/package.nix b/pkgs/by-name/wx/wxedid/package.nix
new file mode 100644
index 000000000000..61227f1564e2
--- /dev/null
+++ b/pkgs/by-name/wx/wxedid/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  wrapGAppsHook3,
+  wxwidgets_3_3,
+}:
+stdenv.mkDerivation rec {
+  pname = "wxedid";
+  version = "0.0.33";
+
+  src = fetchzip {
+    url = "https://downloads.sourceforge.net/project/wxedid/wxedid-${version}.tar.gz";
+    hash = "sha256-ShO2e5rQCVBdgyg4iiFzFEywl2m9A+jILMGI+MT8qgo=";
+  };
+  nativeBuildInputs = [
+    wrapGAppsHook3
+  ];
+  buildInputs = [
+    wxwidgets_3_3
+  ];
+  prePatch = ''
+    patchShebangs src/rcode/rcd_autogen
+  '';
+
+  meta = with lib; {
+    description = "wxWidgets-based EDID (Extended Display Identification Data) editor";
+    homepage = "https://sourceforge.net/projects/wxedid";
+    license = licenses.gpl3Only;
+    mainProgram = "wxedid";
+    maintainers = [ maintainers.meanwhile131 ];
+    platforms = lib.platforms.linux;
+  };
+}
