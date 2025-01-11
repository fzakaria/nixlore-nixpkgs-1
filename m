From: "Olivier 'reivilibre" <git.contact@librepush.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] probe-rs-udev-rules: init at 0-unstable-2024-02-25
Date: Sat, 11 Jan 2025 19:19:00 +0000
Message-ID: <373008.patch.380c7975fd0d@nixpkgs.nixlore.dev>
In-Reply-To: <373008@nixpkgs.nixlore.dev>
References: <373008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373008/commits/380c7975fd0d6038b65b95474b027c1cf35c78cb
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Olivier 'reivilibre <git.contact@librepush.net>
---
 .../pr/probe-rs-udev-rules/package.nix        | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/pr/probe-rs-udev-rules/package.nix

diff --git a/pkgs/by-name/pr/probe-rs-udev-rules/package.nix b/pkgs/by-name/pr/probe-rs-udev-rules/package.nix
new file mode 100644
index 000000000000..14ad3c7f4f44
--- /dev/null
+++ b/pkgs/by-name/pr/probe-rs-udev-rules/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+## Usage
+# In NixOS, simply add this package to services.udev.packages:
+#   services.udev.packages = [ pkgs.probe-rs-udev-rules ];
+
+stdenv.mkDerivation rec {
+  pname = "probe-rs-udev-rules";
+
+  # There is no versioning scheme upstream, so we set this to the date of the commit that most
+  # recently changed the udev rules.
+  version = "0-unstable-2024-02-25";
+
+  src = fetchurl {
+    url = "https://github.com/probe-rs/webpage/raw/c8dbcf00cef641117578aa3eccd26541b0e259f6/src/static/files/69-probe-rs.rules";
+    sha256 = "sha256-SdwESnOuvOKMsTvxyA5c4UwtcS3kU33SlNttepMm7HY=";
+  };
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -D $src $out/lib/udev/rules.d/69-probe-rs.rules
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://probe.rs/docs/getting-started/probe-setup/#udev-rules";
+    description = "probe-rs udev rules list, granting users in the plugdev group access to use compatible USB debug probes";
+    platforms = platforms.linux;
+    license = licenses.gpl2Only; # As noted in licence header for the file itself
+    maintainers = with maintainers; [ reivilibre ];
+  };
+}
