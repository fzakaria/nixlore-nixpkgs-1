From: "hampgoodwin" <hampgoodwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aida-x: init at 1.1.0
Date: Wed, 13 Mar 2024 03:29:15 +0000
Message-ID: <295513.patch.6697a22cf452@nixpkgs.nixlore.dev>
In-Reply-To: <295513@nixpkgs.nixlore.dev>
References: <295513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295513/commits/6697a22cf4527929a8bb25a8ae4803a6bae0afb8
X-GitHub-Login: hampgoodwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aida-x/package.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ai/aida-x/package.nix

diff --git a/pkgs/by-name/ai/aida-x/package.nix b/pkgs/by-name/ai/aida-x/package.nix
new file mode 100644
index 000000000000..17cbc38530dd
--- /dev/null
+++ b/pkgs/by-name/ai/aida-x/package.nix
@@ -0,0 +1,35 @@
+{ lib, stdenv, fetchurl, autoPatchelfHook, dbus, alsaLib, libX11, libXext, libXrandr, libGL, ... }:
+
+stdenv.mkDerivation rec {
+  pname = "aida-x";
+  version = "1.1.0";
+
+  # Add autoPatchelfHook
+  nativeBuildInputs = [ autoPatchelfHook ];
+  # Metadata
+  meta = with lib; {
+    description = "AIDA-X, an Amp Model Player leveraging AI";
+    homepage = "https://github.com/AidsDSP/AIDA-X";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ];
+  };
+
+  # Dependencies
+  buildInputs = [ dbus alsaLib libX11 libXext libXrandr libGL ];
+  # propagatedBuildInputs = [ ];
+
+  # Source
+  src = fetchurl {
+    url = "https://github.com/AidaDSP/AIDA-X/releases/download/1.1.0/AIDA-X-${version
+    }-linux-x86_64.tar.xz";
+    sha256 = "KSuU9jXoreyV8jKA/JTxtt2VS4qUQPPlG36fqovb5UM=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    tar -xf $src -C $out/bin
+  '';
+}
