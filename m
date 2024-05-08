From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ultraleap-udev-rules: init 5.17.1
Date: Wed, 08 May 2024 15:18:14 +0000
Message-ID: <310136.patch.b31fe7ec2072@nixpkgs.nixlore.dev>
In-Reply-To: <310136@nixpkgs.nixlore.dev>
References: <310136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310136/commits/b31fe7ec2072a3aaf6fa8ee9ba69e4a7cd92f00e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ul/ultraleap-udev-rules/package.nix       | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ul/ultraleap-udev-rules/package.nix

diff --git a/pkgs/by-name/ul/ultraleap-udev-rules/package.nix b/pkgs/by-name/ul/ultraleap-udev-rules/package.nix
new file mode 100644
index 000000000000..a83f832cb451
--- /dev/null
+++ b/pkgs/by-name/ul/ultraleap-udev-rules/package.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenv
+, fetchurl
+, binutils
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ultraleap-udev-rules";
+  version = "5.17.1";
+
+  src = fetchurl {
+    url = "https://repo.ultraleap.com/apt/pool/main/u/ultraleap-hand-tracking-service/ultraleap-hand-tracking-service_5.17.1.0-a9f25232-1.0_amd64.deb";
+    hash = "sha256-nZFi5NEzrPf0MMDoEnzDPILaLLtwDx7gTt7/X6uY4OQ=";
+  };
+  
+  buildInputs = [
+    binutils
+  ];
+
+  buildCommand = ''
+    # Unpack
+    ar vx $src
+    tar xvf data.tar.gz
+    mkdir -p $out/lib/udev
+    cp -r lib/udev/rules.d $out/lib/udev
+  '';
+
+  meta = with lib; {
+    description = "Ultraleap Udev Rules";
+    license = licenses.unfree;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ pandapip1 ];
+  };
+}
