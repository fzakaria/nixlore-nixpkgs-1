From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatd: init at 1.1.0
Date: Sat, 24 Feb 2024 02:09:54 +0000
Message-ID: <291039.patch.b0e43542f673@nixpkgs.nixlore.dev>
In-Reply-To: <291039@nixpkgs.nixlore.dev>
References: <291039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291039/commits/b0e43542f6730eed43edc79a93c80b0c086e8ec4
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/ch/chatd/package.nix | 68 +++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ch/chatd/package.nix

diff --git a/pkgs/by-name/ch/chatd/package.nix b/pkgs/by-name/ch/chatd/package.nix
new file mode 100644
index 000000000000..fb02cf142293
--- /dev/null
+++ b/pkgs/by-name/ch/chatd/package.nix
@@ -0,0 +1,68 @@
+{ buildNpmPackage
+, lib
+, electron
+, fetchFromGitHub
+, ollama
+, makeWrapper
+, nix-update-script
+}:
+
+buildNpmPackage rec {
+  pname = "chatd";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "BruceMacD";
+    repo = "chatd";
+    rev = "v${version}";
+    hash = "sha256-3VtF2vLs+bdT9VX3A+A8hntzNZZ+SL5UZqs5Cm/1264=";
+  };
+
+  npmDepsHash = "sha256-RwugV6548zaxuAHoWImNKKokPkMnCWQWaUvQhH/AxGU=";
+
+  dontNpmBuild = true;
+
+  npmFlags = [ "--ignore-scripts" ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    electron
+  ];
+
+  postPatch = ''
+    # basically https://github.com/BruceMacD/chatd/pull/35
+    # requires a new release to work with remote ollama instances
+    substituteInPlace src/service/ollama/ollama.js \
+      --replace 'this.host = "http://127.0.0.1:11434";' 'this.host = process.env.OLLAMA_HOST || "http://127.0.0.1:11434";'
+  '';
+
+  buildPhase = ''
+  runHook preBuild
+
+  runHook postBuild
+  '';
+
+  installPhase = ''
+    mkdir -p $out/{bin,share}
+    cp -r . $out/share/chatd
+    rm -rf $out/share/electron{,-winstaller} $(find $out -name 'win32')
+
+    for bin in ollama-darwin ollama-linux; do
+      makeWrapper ${lib.getExe ollama} $out/share/chatd/src/service/ollama/runners/$bin
+    done
+
+    makeWrapper ${lib.getExe electron} $out/bin/chatd \
+      --add-flags $out/share/chatd/src/index.js
+  '';
+
+  passthru.updateScript = nix-update-script {};
+
+  meta = with lib; {
+    mainProgram = "chatd";
+    description = "Chat with your documents using local AI";
+    homepage = "https://github.com/BruceMacD/chatd";
+    maintainers = [ maintainers.lucasew ];
+    platforms = electron.meta.platforms;
+    license = licenses.mit;
+  };
+}
