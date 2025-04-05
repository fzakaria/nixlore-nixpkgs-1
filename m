From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/29] yaziPlugins.relative-motions: init at 25.2.7-unstable-2025-04-07
Date: Sat, 05 Apr 2025 04:18:29 +0000
Message-ID: <396196.patch.88142f876461@nixpkgs.nixlore.dev>
In-Reply-To: <396196@nixpkgs.nixlore.dev>
References: <396196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396196/commits/88142f876461ed90cb9cfe8eb84c361e0d282894
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../yazi/plugins/relative-motions/default.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/relative-motions/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/relative-motions/default.nix b/pkgs/by-name/ya/yazi/plugins/relative-motions/default.nix
new file mode 100644
index 000000000000..1f1182a5e8f9
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/relative-motions/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "relative-motions.yazi";
+  version = "25.2.7-unstable-2025-04-07";
+
+  src = fetchFromGitHub {
+    owner = "dedukun";
+    repo = "relative-motions.yazi";
+    rev = "61ae7950daeea3e1d960aa777b7a07cde4539b29";
+    hash = "sha256-L5B5X762rBoxgKrUi0uRLDmAOJ/jPALc2bP9MYLiGYw=";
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
+    description = "Yazi plugin based about vim motions.";
+    homepage = "https://github.com/dedukun/relative-motions.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}
