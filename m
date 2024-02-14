From: "Sebastian Krohn" <seb@ds.ag>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] k5prog: init at unstable-2023-12-29
Date: Wed, 14 Feb 2024 09:02:22 +0000
Message-ID: <288751.patch.797a846d7764@nixpkgs.nixlore.dev>
In-Reply-To: <288751@nixpkgs.nixlore.dev>
References: <288751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288751/commits/797a846d7764fcb82aab74ae5747982f19fa66a4
X-GitHub-Login: dramaturg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/k5prog/default.nix | 35 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/radio/k5prog/default.nix

diff --git a/pkgs/applications/radio/k5prog/default.nix b/pkgs/applications/radio/k5prog/default.nix
new file mode 100644
index 000000000000..a88718e83746
--- /dev/null
+++ b/pkgs/applications/radio/k5prog/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gsettings-desktop-schemas
+, unstableGitUpdater
+}:
+
+stdenv.mkDerivation rec {
+  pname = "k5prog";
+  version = "unstable-2023-12-29";
+
+  src = fetchFromGitHub {
+    owner = "sq5bpf";
+    repo = "k5prog";
+    rev = "241ab18b61f6d8933fecf60643fe94322fbf4198";
+    hash = "sha256-uzhTYCpNjm/I+qlHUF6t9+hGjAvXFlzUM34SAxX5OjE=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp k5prog $out/bin/
+  '';
+
+  passthru.updateScript = unstableGitUpdater {
+    url = "https://github.com/sq5bpf/k5prog.git";
+  };
+
+  meta = with lib; {
+    description = "Quansheng UV-K5 EEPROM and flash programmer";
+    homepage = "https://github.com/sq5bpf/k5prog";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ dramaturg ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47d842460f08..b5dad6699e20 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5769,6 +5769,8 @@ with pkgs;
 
   jwx = callPackage ../tools/security/jwx { } ;
 
+  k5prog = callPackage ../applications/radio/k5prog { };
+
   kapacitor = callPackage ../servers/monitoring/kapacitor { };
 
   karma = callPackage ../servers/monitoring/karma { };
