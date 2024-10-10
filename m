From: "Soham S Gumaste" <sgumas2@uic.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ryzen-ppd: init at 0.4.1
Date: Thu, 10 Oct 2024 00:16:40 +0000
Message-ID: <347625.patch.26bb7a6e335b@nixpkgs.nixlore.dev>
In-Reply-To: <347625@nixpkgs.nixlore.dev>
References: <347625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347625/commits/26bb7a6e335bb00cd62eda8a34850589fb0edf4f
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ryzen-ppd/default.nix | 48 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 ++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/os-specific/linux/ryzen-ppd/default.nix

diff --git a/pkgs/os-specific/linux/ryzen-ppd/default.nix b/pkgs/os-specific/linux/ryzen-ppd/default.nix
new file mode 100644
index 000000000000..8d01e0f43d44
--- /dev/null
+++ b/pkgs/os-specific/linux/ryzen-ppd/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  fetchFromGitHub,
+  ryzenadj,
+  dbus,
+  upower,
+  gobject-introspection,
+  wrapGAppsNoGuiHook,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "ryzen-ppd";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "xsmile";
+    repo = "ryzen-ppd";
+    rev = "${version}";
+    sha256 = "sha256-ZXQ1lsJ+HPAlttIwWr0ACsUbwIKo1psz1rhxO8S70fw=";
+  };
+
+  propagatedBuildInputs = [
+    ryzenadj
+    dbus
+    upower
+    python3Packages.distutils
+    python3Packages.pygobject3
+    python3Packages.dbus-next
+  ];
+
+  buildInputs = [
+    gobject-introspection
+    wrapGAppsNoGuiHook
+  ];
+
+  makeWrapperArgs = [ "--prefix LD_LIBRARY_PATH : ${ryzenadj}/lib" ];
+
+  pipInstallFlags = [ "--install-option='--optimize=1'" ];
+
+  meta = with lib; {
+    description = "Power Profiles Daemon Driver for AMD Ryzen";
+    homepage = "https://github.com/xsmile/ryzen-ppd";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ SohamG ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7cb8c3931a1..8f6ac5d5f86c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25884,6 +25884,10 @@ with pkgs;
 
   projecteur = libsForQt5.callPackage ../os-specific/linux/projecteur { };
 
+  ryzen-ppd = callPackage ../os-specific/linux/ryzen-ppd {
+    inherit python3Packages;
+  };
+
   smemstat = callPackage ../os-specific/linux/smemstat { };
 
   tgt = callPackage ../tools/networking/tgt { };
