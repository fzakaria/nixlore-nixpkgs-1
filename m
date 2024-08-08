From: "emily" <ek@kyouma.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] vapoursynth-hqdn3d: init at unstable-2023-07-09
Date: Thu, 08 Aug 2024 22:34:38 +0000
Message-ID: <333321.patch.c393af3e667c@nixpkgs.nixlore.dev>
In-Reply-To: <333321@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321/commits/c393af3e667c2af7f6da15308d379a96320f4427
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/va/vapoursynth-hqdn3d/package.nix | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/va/vapoursynth-hqdn3d/package.nix

diff --git a/pkgs/by-name/va/vapoursynth-hqdn3d/package.nix b/pkgs/by-name/va/vapoursynth-hqdn3d/package.nix
new file mode 100644
index 000000000000..d5575b02ba95
--- /dev/null
+++ b/pkgs/by-name/va/vapoursynth-hqdn3d/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  vapoursynth,
+}:
+
+stdenv.mkDerivation {
+  pname = "vapoursynth-hqdn3d";
+  version = "unstable-2023-07-09";
+
+  src = fetchFromGitHub {
+    owner = "Hinterwaeldlers";
+    repo = "vapoursynth-hqdn3d";
+    rev = "eb820cb23f7dc47eb67ea95def8a09ab69251d30";
+    hash = "sha256-BObHZs7GQW6UFUwohII1MXHtk5ooGh/LfZ3ZsqoPQBU=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [ vapoursynth ];
+
+  configureFlags = [ "--libdir=$(out)/lib/vapoursynth" ];
+
+  postInstall = ''
+    rm -f $out/lib/vapoursynth/*.la
+  '';
+
+  meta = {
+    inherit (vapoursynth.meta) platforms;
+    description = "Plugin for VapourSynth: hqdn3d";
+    homepage = "https://github.com/Hinterwaeldlers/vapoursynth-hqdn3d";
+    license = with lib.licenses; [ gpl2Plus ];
+    maintainers = with lib.maintainers; [ snaki ];
+  };
+}
