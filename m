From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/29] yaziPlugins.mediainfo: init at 25.2.7-unstable-2025-04-5
Date: Sat, 05 Apr 2025 04:18:25 +0000
Message-ID: <396196.patch.a204dc4b7232@nixpkgs.nixlore.dev>
In-Reply-To: <396196@nixpkgs.nixlore.dev>
References: <396196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396196/commits/a204dc4b723236a152abdf898164ab0c49035683
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/mediainfo/default.nix     | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix b/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
new file mode 100644
index 000000000000..ffcbd12286be
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "mediainfo.yazi";
+  version = "25.2.7-unstable-2025-04-05";
+
+  src = fetchFromGitHub {
+    owner = "boydaihungst";
+    repo = "mediainfo.yazi";
+    rev = "436cb5f04d6e5e86ddc0386527254d87b7751ec8";
+    hash = "sha256-oFp8mJ62FsJX46mKQ7/o6qXPC9qx3+oSfqS0cKUZETI=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r . $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Yazi plugin for previewing media files.";
+    homepage = "https://github.com/boydaihungst/mediainfo.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}
