From: "maixnor" <46966993+maixnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ollama-bin from github release
Date: Fri, 10 Nov 2023 03:59:21 +0000
Message-ID: <266586.patch.cb423704fe9f@nixpkgs.nixlore.dev>
In-Reply-To: <266586@nixpkgs.nixlore.dev>
References: <266586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266586/commits/cb423704fe9f02b556a8692ec1638eb62b158d62
X-GitHub-Login: maixnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ollama-bin/default.nix | 36 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/tools/misc/ollama-bin/default.nix

diff --git a/pkgs/tools/misc/ollama-bin/default.nix b/pkgs/tools/misc/ollama-bin/default.nix
new file mode 100644
index 000000000000..018fa0fef5d4
--- /dev/null
+++ b/pkgs/tools/misc/ollama-bin/default.nix
@@ -0,0 +1,36 @@
+{ stdenv
+, pkgs
+, lib
+, fetchurl
+, autoPatchelfHook
+}:
+
+stdenv.mkDerivation rec {
+  name = "ollama-bin";
+  version = "0.1.8";
+
+  src = fetchurl {
+    url = "https://github.com/jmorganca/ollama/releases/download/${version}/ollama-linux-amd64";
+    hash = "sha256-WxRimPMHV2qbePUu9EVniApXy2NrLK97LsXO+Burdkk=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  dontUnpack = true;
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -m755 -D $src $out/bin/ollama
+  '';
+
+  meta = with lib; {
+    homepage = "https://ollama.ai";
+    description = "Get up and running with large language models, locally";
+    platforms = platforms.linux;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ea92e283ab6..f3b14ff3a9a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -826,6 +826,8 @@ with pkgs;
 
   ollama = callPackage ../tools/misc/ollama {  };
 
+  ollama-bin = callPackage ../tools/misc/ollama-bin {  };
+
   ots = callPackage ../tools/security/ots {  };
 
   credential-detector = callPackage ../tools/security/credential-detector { };
