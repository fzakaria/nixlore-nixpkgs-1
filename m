From: "Sam Connelly" <myclevorname@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] metadata: init at 0.1.9
Date: Wed, 26 Jun 2024 23:28:31 +0000
Message-ID: <322772.patch.132247957e36@nixpkgs.nixlore.dev>
In-Reply-To: <322772@nixpkgs.nixlore.dev>
References: <322772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322772/commits/132247957e363d5483dda7d42cc6b8d071c15970
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metadata/package.nix | 39 ++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/me/metadata/package.nix

diff --git a/pkgs/by-name/me/metadata/package.nix b/pkgs/by-name/me/metadata/package.nix
new file mode 100644
index 000000000000..5be77c934d36
--- /dev/null
+++ b/pkgs/by-name/me/metadata/package.nix
@@ -0,0 +1,39 @@
+{ stdenv, lib, fetchFromGitHub, pkg-config, ffmpeg, rustPlatform, asciidoc, libavutil }:
+rustPlatform.buildRustPackage rec {
+  pname = "metadata";
+  version = "0.1.9";
+
+  src = fetchFromGitHub {
+    owner = "zmwangx";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-OFWdCV9Msy/mNaSubqoJi4tBiFqL7RuWWQluSnKe4fU=";
+  };
+
+  cargoHash = "sha256-F5jXS/W600nbQtu1FD4+DawrFsO+5lJjvAvTiFKT840=";
+
+  # Build-time
+  nativeBuildInputs = [ pkg-config asciidoc ];
+
+  postBuildHook = "a2x --doctype manpage --format manpage man/metadata.1.adoc";
+  postInstallHook = ''
+    mkdir -p $out/share/man
+    cp man/metadata.1 $out/share/man/
+  '';
+
+  # Run-time AND build-time
+  BuildInputs = [ ffmpeg libavutil ];
+
+  meta = {
+    description = "Media file metadata for human consumption";
+    longDescription = ''
+      metadata is a media metadata parser and formatter designed for human consumption.
+      Powered by FFmpeg.
+    '';
+    maintainers = with lib.maintainers; [ clevor ];
+    license = lib.licenses.mit;
+    homepage = "https://github.com/zmwangx/metadata";
+    platforms = lib.platforms.linux;
+    mainProgram = "metadata";
+  };
+}
