From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] swh: init at 4.0.0
Date: Tue, 28 May 2024 16:41:49 +0000
Message-ID: <315400.patch.f41588620578@nixpkgs.nixlore.dev>
In-Reply-To: <315400@nixpkgs.nixlore.dev>
References: <315400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315400/commits/f415886205781102a38502a616aa91541d0e8f75
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrap `swh` application with `writeShellApplication` to avoid exposing internal Python modules.

Using `writeShellApplication` ensures that the underlying Python packages and modules remain hidden.
`toPythonApplication` could not be used due to infinite recursion issues caused by circular dependencies between Python modules.
---
 pkgs/by-name/sw/swh/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/sw/swh/package.nix

diff --git a/pkgs/by-name/sw/swh/package.nix b/pkgs/by-name/sw/swh/package.nix
new file mode 100644
index 000000000000..ef90e1d9cf34
--- /dev/null
+++ b/pkgs/by-name/sw/swh/package.nix
@@ -0,0 +1,24 @@
+{
+  python3Packages,
+  writeShellApplication,
+  withSwhPythonPackages ? [
+    python3Packages.swh-auth
+    python3Packages.swh-model
+    python3Packages.swh-scanner
+    python3Packages.swh-web-client
+  ],
+}:
+
+let
+  python3' = python3Packages.python.withPackages (ps: with ps; [ swh-core ] ++ withSwhPythonPackages);
+in
+writeShellApplication {
+  name = "swh";
+  text = ''
+    ${python3'}/bin/swh "$@"
+  '';
+  meta = {
+    inherit (python3Packages.swh-core.meta) license mainProgram platforms;
+    description = "Software Heritage command-line client";
+  };
+}
