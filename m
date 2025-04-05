From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/29] yaziPlugins.smart-filter: init at 25.2.26-unstable-2025-03-02
Date: Sat, 05 Apr 2025 04:18:20 +0000
Message-ID: <396196.patch.3cbedad39ae7@nixpkgs.nixlore.dev>
In-Reply-To: <396196@nixpkgs.nixlore.dev>
References: <396196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396196/commits/3cbedad39ae7bdd57de8c2fd372021e69bf5794d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/smart-filter/default.nix  | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/smart-filter/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/smart-filter/default.nix b/pkgs/by-name/ya/yazi/plugins/smart-filter/default.nix
new file mode 100644
index 000000000000..21a19ff0d69d
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/smart-filter/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "smart-filter.yazi";
+  version = "25.2.26-unstable-2025-03-02";
+
+  src = fetchFromGitHub {
+    owner = "yazi-rs";
+    repo = "plugins";
+    rev = "b44c245500b34e713732a9130bf436b13b4777e9";
+    hash = "sha256-nZ8yfnKvNLM5aA+mmQ3PkfM5lwSKwWnkQewcg9GwseI=";
+  };
+
+  # NOTE: License is a relative symbolic link
+  # We remove the link and copy the true license
+  installPhase = ''
+    runHook preInstall
+
+    cp -r smart-filter.yazi $out
+    rm $out/LICENSE
+    cp LICENSE $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Previewing archive contents with smart-filter";
+    homepage = "https://yazi-rs.github.io";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}
