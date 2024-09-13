From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openpnp: init at 2.0
Date: Fri, 13 Sep 2024 11:30:15 +0000
Message-ID: <341563.patch.a17935680bcb@nixpkgs.nixlore.dev>
In-Reply-To: <341563@nixpkgs.nixlore.dev>
References: <341563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341563/commits/a17935680bcb35ff02207b0764e26823513594bf
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This packages OpenPnP, "an Open Source SMT pick and place system that
includes ready to run software, and hardware designs that you can build
and modify. You can also use OpenPnP software to run a pick and place
machine of your own design, or with existing commercial machines, giving
them abilities they never had with their OEM software".

We pick the .jar files from their release tarball.
Due to an upstream issue, it's not possible to run this with the default
JRE (17).

The application welcome dialog complains about not being able to find
OPENPNP_2_0.md, which it seems to try to pick up from the current
working directory, or `Main.getSourceUri()` - so it's unclear how this
could have worked in first place in anything else than a source checkout.

After pressing OK, the GUI seems to start up.
---
 pkgs/by-name/op/openpnp/package.nix | 37 +++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/op/openpnp/package.nix

diff --git a/pkgs/by-name/op/openpnp/package.nix b/pkgs/by-name/op/openpnp/package.nix
new file mode 100644
index 000000000000..6f3c7c68944b
--- /dev/null
+++ b/pkgs/by-name/op/openpnp/package.nix
@@ -0,0 +1,37 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  # needs to be jre8 due to https://github.com/openpnp/openpnp/issues/1361
+  jre8,
+  makeWrapper,
+}:
+stdenv.mkDerivation {
+  pname = "openpnp";
+  version = "2.0";
+
+  src = fetchurl {
+    url = "https://s3-us-west-2.amazonaws.com/openpnp/OpenPnP-unix-develop.tar.gz";
+    hash = "sha256-PwBumcz2T+pMBQRmP22GBEwDbwsvxyMYGASSD2qz510=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/libexec/openpnp
+    cp openpnp-gui-0.0.1-alpha-SNAPSHOT.jar $out/libexec/openpnp/
+    cp lib/*.jar $out/libexec/openpnp/
+
+    mkdir -p $out/bin
+    makeWrapper ${jre8}/bin/java $out/bin/openpnp \
+      --add-flags "-cp $out/libexec/openpnp/\* org.openpnp.Main"
+  '';
+
+  meta = with lib; {
+    description = "Open Source SMT pick and place system";
+    homepage = "https://openpnp.org/";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.flokli ];
+    platforms = platforms.linux;
+  };
+}
