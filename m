From: "Marce Coll" <marce@dziban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minifox: init at 0.11
Date: Thu, 11 Jan 2024 11:55:31 +0000
Message-ID: <280265.patch.8476e4c188a1@nixpkgs.nixlore.dev>
In-Reply-To: <280265@nixpkgs.nixlore.dev>
References: <280265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280265/commits/8476e4c188a198c256eff3618db0eeafa07ea092
X-GitHub-Login: MarceColl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minifox is a third-party implementation client for the FoxWQ
Go server.
---
 maintainers/maintainer-list.nix     |  6 +++
 pkgs/by-name/mi/minifox/package.nix | 60 +++++++++++++++++++++++++++++
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/mi/minifox/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 078936c59290..e0fa71675307 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11785,6 +11785,12 @@
     githubId = 158568;
     name = "Matthias C. M. Troffaes";
   };
+  mcoll = {
+    email = "marce@dziban.net";
+    github = "marcecoll";
+    githubId = 1399250;
+    name = "Marce Coll";
+  };
   McSinyx = {
     email = "cnx@loang.net";
     github = "McSinyx";
diff --git a/pkgs/by-name/mi/minifox/package.nix b/pkgs/by-name/mi/minifox/package.nix
new file mode 100644
index 000000000000..144ea0653497
--- /dev/null
+++ b/pkgs/by-name/mi/minifox/package.nix
@@ -0,0 +1,60 @@
+{ lib
+, stdenv
+, fetchurl
+, sqlite
+, libGL
+, libpng
+, libgcc
+, zlib
+, unzip
+, autoPatchelfHook
+, makeWrapper
+}:
+
+stdenv.mkDerivation rec {
+  pname = "minifox";
+  version = "0.11";
+
+  src = fetchurl {
+    url = "https://github.com/openfoxwq/openfoxwq.github.io/releases/download/v${version}/minifox-v${version}-linux.zip";
+    hash = "sha256-TG516VY3+5E8Sb0C9JpxGjlY71NTc2AerJkD944c9ls=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    unzip
+  ];
+
+  buildInputs = [
+    makeWrapper
+    libGL
+    sqlite
+    zlib
+    libpng
+    libgcc
+    stdenv.cc.cc.lib
+  ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+    install -m755 -D minifox $out/bin/minifox
+    install -m755 -D -d asset $out/bin/asset
+    for file in $(find asset -type f); do
+      install -m 644 -D $file $out/bin/$file
+    done
+
+    wrapProgram "$out/bin/minifox" --run 'export MINIFOXWQ_DATA_DIR="$HOME/.openfoxwq"' --run 'mkdir -p "$HOME/.openfoxwq"'
+  '';
+
+  meta = with lib; {
+    homepage = "https://openfoxwq.github.io/";
+    description = "MiniFox third party unofficial client for Fox Go server";
+    platforms = platforms.linux;
+    mainProgram = "minifox";
+    maintainers = [ maintainers.mcoll ];
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
