From: "Emre Cebi" <emre@cebi.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] objects-rotator: init at 0.1.40
Date: Wed, 17 Jul 2024 15:03:18 +0000
Message-ID: <327943.patch.bd1d3215a037@nixpkgs.nixlore.dev>
In-Reply-To: <327943@nixpkgs.nixlore.dev>
References: <327943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327943/commits/bd1d3215a03714d80b50b6f6d67d0b8db361cf8a
X-GitHub-Login: samemrecebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/objects-rotator/package.nix | 40 +++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ob/objects-rotator/package.nix

diff --git a/pkgs/by-name/ob/objects-rotator/package.nix b/pkgs/by-name/ob/objects-rotator/package.nix
new file mode 100644
index 000000000000..38d553942230
--- /dev/null
+++ b/pkgs/by-name/ob/objects-rotator/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  gcc,
+  SDL2,
+}:
+stdenv.mkDerivation rec {
+  pname = "objectsRotator";
+  version = "0.1.40";
+
+  src = fetchFromGitHub {
+    owner = "KacperMachaj1";
+    repo = "ObjectsRotator";
+    rev = "a5b0ec2f66066cc6ed26df839020d6e55d54b1c8";
+    hash = "sha256-Nq+EfRrbFd7uQ0Aq8CXKbmAYrm4PUMsvVUz8/2u8hhk=";
+  };
+
+  meta = with lib; {
+    description = "Objects Rotator is a handy app designed to display and rotate 3D objects efficiently ";
+    homepage = "https://github.com/KacperMachaj1/ObjectsRotator";
+    license = licenses.eupl12;
+    platforms = lib.platforms.all;
+    maintainers = [maintainers.samemrecebi];
+  };
+
+  buildInputs = [
+    gcc
+    SDL2
+  ];
+
+  buildPhase = ''
+    make
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp objectsRotator $out/bin/
+  '';
+}
