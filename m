From: "Louis Thevenet" <louis.tvnt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsmixer: init at 0.5.5
Date: Sun, 09 Mar 2025 08:46:43 +0000
Message-ID: <388391.patch.f4d30027df04@nixpkgs.nixlore.dev>
In-Reply-To: <388391@nixpkgs.nixlore.dev>
References: <388391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388391/commits/f4d30027df0448734fd0bd93ea2ddb91425d276f
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsmixer/package.nix | 35 +++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/rs/rsmixer/package.nix

diff --git a/pkgs/by-name/rs/rsmixer/package.nix b/pkgs/by-name/rs/rsmixer/package.nix
new file mode 100644
index 000000000000..ab6902783201
--- /dev/null
+++ b/pkgs/by-name/rs/rsmixer/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  libpulseaudio,
+}:
+let
+  version = "0.5.5";
+in
+rustPlatform.buildRustPackage {
+  pname = "rsmixer";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "jantap";
+    repo = "rsmixer";
+    tag = "v${version}";
+    hash = "sha256-HvmX3GCMExkQ74OGiYsDlsNfJk+i258A5seNy3e+wCw=";
+  };
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-AWrPjHzxS74nrzdC7OMsMPKe6YL8SLfYxBKqnksys/I=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libpulseaudio ];
+
+  meta = {
+    description = "TUI PulseAudio volume mixer";
+    homepage = "https://github.com/jantap/rsmixer";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    mainProgram = "rsmixer";
+    maintainers = with lib.maintainers; [ louis-thevenet ];
+  };
+}
