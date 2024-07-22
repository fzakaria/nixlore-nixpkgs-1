From: "e-renna" <ann3r@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] owncloud-client-nautilus: init at 5.0.0
Date: Mon, 22 Jul 2024 17:54:54 +0000
Message-ID: <329209.patch.8aa88958e060@nixpkgs.nixlore.dev>
In-Reply-To: <329209@nixpkgs.nixlore.dev>
References: <329209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329209/commits/8aa88958e060dd77bd0b19872cb33dca2bde35fb
X-GitHub-Login: 4nner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ow/owncloud-client-nautilus/package.nix   | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ow/owncloud-client-nautilus/package.nix

diff --git a/pkgs/by-name/ow/owncloud-client-nautilus/package.nix b/pkgs/by-name/ow/owncloud-client-nautilus/package.nix
new file mode 100644
index 000000000000..3971ab03130c
--- /dev/null
+++ b/pkgs/by-name/ow/owncloud-client-nautilus/package.nix
@@ -0,0 +1,31 @@
+{ python3, fetchFromGitHub, gnome, stdenv, lib }:
+stdenv.mkDerivation rec {
+  pname = "owncloud-client-nautilus";
+  version = "5.0.0";
+
+  src = fetchFromGitHub {
+      owner = "owncloud";
+      repo = "client-desktop-shell-integration-nautilus";
+      rev = "refs/tags/v${version}";
+      hash = "sha256-BhluDyMBrv6K85VjHWFO48y8hp36FmMs1U342yuQdi8=";
+  };
+
+  buildInputs = [
+    gnome.nautilus-python
+    python3.pkgs.pygobject3
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm555 ./src/syncstate.py -t $out/share/nautilus-python/extensions
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "ownCloud client extension for Nautilus.";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ e-renna ];
+    homepage = "https://github.com/owncloud/client-desktop-shell-integration-nautilus";
+    platforms = platforms.linux;
+  };
+}
\ No newline at end of file
