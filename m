From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wondershaper: init at unstable-2021-10-15
Date: Fri, 16 Feb 2024 21:48:46 +0000
Message-ID: <289389.patch.235896fe6b9f@nixpkgs.nixlore.dev>
In-Reply-To: <289389@nixpkgs.nixlore.dev>
References: <289389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289389/commits/235896fe6b9f8695d14d13d3cfe5f79e23f420c5
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/magnific0/wondershaper/
Closes #289268
---
 pkgs/by-name/wo/wondershaper/package.nix | 31 ++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/wo/wondershaper/package.nix

diff --git a/pkgs/by-name/wo/wondershaper/package.nix b/pkgs/by-name/wo/wondershaper/package.nix
new file mode 100644
index 000000000000..2d10f48d0cb3
--- /dev/null
+++ b/pkgs/by-name/wo/wondershaper/package.nix
@@ -0,0 +1,31 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wondershaper";
+  version = "unstable-2021-10-15";
+
+  src = fetchFromGitHub {
+    owner = "magnific0";
+    repo = "wondershaper";
+    rev = "98792b55c2ebf4ab4cafffb0780e0c4185fdc03d";
+    hash = "sha256-kt5f1dA3fSR5Xsuvh6ZvcY/SFeac8P9MAlwSAJ586W0=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $src/wondershaper $out/bin
+  '';
+
+  meta = with lib; {
+    description = "Command-line utility for limiting an adapter's bandwidth";
+    homepage = "https://github.com/magnific0/wondershaper/";
+    changelog = "https://github.com/magnific0/wondershaper/blob/${src.rev}/ChangeLog";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ iogamaster ];
+    mainProgram = "wondershaper";
+    platforms = platforms.all;
+  };
+}
