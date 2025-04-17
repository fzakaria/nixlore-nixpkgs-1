From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] open-timeline-io: init at 0.17.0
Date: Thu, 17 Apr 2025 11:38:38 +0000
Message-ID: <399446.patch.74a25d1e746f@nixpkgs.nixlore.dev>
In-Reply-To: <399446@nixpkgs.nixlore.dev>
References: <399446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399446/commits/74a25d1e746f9d60297cba059595a34fcf954b74
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New dependency for kdenlive.
---
 pkgs/by-name/op/open-timeline-io/package.nix | 45 ++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/op/open-timeline-io/package.nix

diff --git a/pkgs/by-name/op/open-timeline-io/package.nix b/pkgs/by-name/op/open-timeline-io/package.nix
new file mode 100644
index 000000000000..a944810fd890
--- /dev/null
+++ b/pkgs/by-name/op/open-timeline-io/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  imath,
+  rapidjson,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "open-timeline-io";
+  version = "0.17.0";
+
+  src = fetchFromGitHub {
+    owner = "AcademySoftwareFoundation";
+    repo = "OpenTimelineIO";
+    rev = "v${version}";
+    hash = "sha256-53KXjbhHxuEtu6iRGWrirvFamuZ/WbOTcKCfs1iqKmM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  propagatedBuildInputs = [
+    imath
+  ];
+
+  buildInputs = [
+    rapidjson
+  ];
+
+  cmakeFlags = [
+    "-DOTIO_DEPENDENCIES_INSTALL=0"
+    "-DOTIO_FIND_IMATH=1"
+  ];
+
+  meta = {
+    description = "Open Source API and interchange format for editorial timeline information";
+    homepage = "https://github.com/AcademySoftwareFoundation/OpenTimelineIO";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+  };
+}
