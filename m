From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] emilua: add setup hook that populates EMILUA_PATH
Date: Thu, 05 Sep 2024 20:24:32 +0000
Message-ID: <339898.patch.f3d6b2ebef90@nixpkgs.nixlore.dev>
In-Reply-To: <339898@nixpkgs.nixlore.dev>
References: <339898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339898/commits/f3d6b2ebef9041b89ce6a5ad929425bddb15c863
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../development/interpreters/emilua/default.nix |  7 +++++++
 .../interpreters/emilua/setup-hook.sh           | 17 +++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/interpreters/emilua/setup-hook.sh

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index bdacb3a5c087..bb8b22069f86 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -110,6 +110,13 @@ stdenv.mkDerivation (self: {
     "--no-suite" "libpsx"
   ];
 
+  postInstall = ''
+    mkdir -p $out/nix-support
+    cp ${./setup-hook.sh} $out/nix-support/setup-hook
+    substituteInPlace $out/nix-support/setup-hook \
+      --replace @sitePackages@ "${self.passthru.sitePackages}"
+  '';
+
   passthru = {
     updateScript = gitUpdater {rev-prefix = "v";};
     inherit boost;
diff --git a/pkgs/development/interpreters/emilua/setup-hook.sh b/pkgs/development/interpreters/emilua/setup-hook.sh
new file mode 100644
index 000000000000..034b52796468
--- /dev/null
+++ b/pkgs/development/interpreters/emilua/setup-hook.sh
@@ -0,0 +1,17 @@
+addEmiluaPath() {
+  addToSearchPathWithCustomDelimiter : EMILUA_PATH $1/@sitePackages@
+}
+
+toEmiluaPath() {
+    local paths="$1"
+    local result=
+    for i in $paths; do
+        p="$i/@sitePackages@"
+        result="${result}${result:+:}$p"
+    done
+    echo $result
+}
+
+if [ -z "${dontAddEmiluaPath:-}" ]; then
+    addEnvHooks "$hostOffset" addEmiluaPath
+fi
