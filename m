From: "Michael Glass" <me@mike.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] percona-toolkit: init at 3.2.0
Date: Tue, 16 Jul 2024 13:08:45 +0000
Message-ID: <327647.patch.6ab1c5291d8c@nixpkgs.nixlore.dev>
In-Reply-To: <327647@nixpkgs.nixlore.dev>
References: <327647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327647/commits/6ab1c5291d8c691c57e4bacb6b0b24beba692fdb
X-GitHub-Login: michaelglass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/percona-toolkit/package.nix | 51 +++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/pe/percona-toolkit/package.nix

diff --git a/pkgs/by-name/pe/percona-toolkit/package.nix b/pkgs/by-name/pe/percona-toolkit/package.nix
new file mode 100644
index 000000000000..e544bfef1710
--- /dev/null
+++ b/pkgs/by-name/pe/percona-toolkit/package.nix
@@ -0,0 +1,51 @@
+{
+  stdenv,
+  lib,
+  perlPackages,
+  makeWrapper,
+}:
+
+let
+  perconaToolkit = perlPackages.PerconaToolkit;
+in
+
+stdenv.mkDerivation {
+  pname = perconaToolkit.name;
+  version = perconaToolkit.version;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  src = perconaToolkit;
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    # make sure dest already exists before symlink
+    # this prevents installing a broken link into the path
+    ln -s ${perconaToolkit}/lib $out/lib
+    ln -s ${perconaToolkit}/share $out/share
+
+    for cmd in ${perconaToolkit}/bin/*; do
+        ln -s $cmd $out/bin
+    done
+  '';
+
+  dontStrip = true;
+  postFixup = ''
+    for cmd in $out/bin/*; do
+        wrapProgram $cmd --prefix PERL5LIB
+    done
+  '';
+
+  meta = {
+    inherit (perconaToolkit.meta)
+      description
+      homepage
+      license
+      platforms
+      changelog
+      ;
+
+    maintainers = with lib.maintainers; [ michaelglass ];
+  };
+}
