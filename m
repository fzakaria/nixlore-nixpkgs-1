From: "crav0" <pabllo@crav0.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] badwolf
Date: Thu, 19 Jun 2025 12:31:38 +0000
Message-ID: <418145.patch.8602241a8e52@nixpkgs.nixlore.dev>
In-Reply-To: <418145@nixpkgs.nixlore.dev>
References: <418145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418145/commits/8602241a8e52ff4c4561ebebad5b550e8fa66557
X-GitHub-Login: pcrav0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/badwolf/default.nix   | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/badwolf/default.nix

diff --git a/pkgs/applications/networking/browsers/badwolf/default.nix b/pkgs/applications/networking/browsers/badwolf/default.nix
new file mode 100644
index 000000000000..32a8c9cac961
--- /dev/null
+++ b/pkgs/applications/networking/browsers/badwolf/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, fetchgit
+, ninja
+, pkg-config
+, ed
+, wrapGAppsHook3
+, webkitgtk_4_1
+, libxml2
+, glib-networking
+, gettext
+}:
+
+stdenv.mkDerivation rec {
+  pname = "badwolf";
+  version = "1.3.0";
+
+  src = fetchgit {
+    url = "https://hacktivis.me/git/badwolf.git";
+    rev = "v${version}";
+    hash = "sha256-feWSxK9TJ5MWxUKutuTcdmMk5IbLjNseUAvfm20kQ1U=";
+  };
+
+  # configure script not accepting '--prefix'
+  prefixKey = "PREFIX=";
+
+  nativeBuildInputs = [
+    ninja
+    pkg-config
+    ed
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    webkitgtk_4_1
+    libxml2
+    gettext
+    glib-networking
+  ];
+
+  meta = with lib; {
+    description = "Minimalist and privacy-oriented WebKitGTK+ browser";
+    mainProgram = "badwolf";
+    homepage = "https://hacktivis.me/projects/badwolf";
+    license = with licenses; [ bsd3 cc-by-sa-40 ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ laalsaas aleksana ];
+  };
+}
