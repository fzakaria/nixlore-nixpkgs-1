From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geekbench-ai: init at 1.1.0
Date: Fri, 20 Sep 2024 00:58:15 +0000
Message-ID: <343152.patch.86025003dee7@nixpkgs.nixlore.dev>
In-Reply-To: <343152@nixpkgs.nixlore.dev>
References: <343152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343152/commits/86025003dee7366441fff87e296c73f15e7d4b08
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geekbench-ai/package.nix | 54 ++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ge/geekbench-ai/package.nix

diff --git a/pkgs/by-name/ge/geekbench-ai/package.nix b/pkgs/by-name/ge/geekbench-ai/package.nix
new file mode 100644
index 000000000000..a1d3f52e45a3
--- /dev/null
+++ b/pkgs/by-name/ge/geekbench-ai/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  autoPatchelfHook,
+  khronos-ocl-icd-loader,
+  libgcc,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "geekbench-ai";
+  version = "1.1.0";
+
+  src = fetchzip {
+    url = "https://cdn.geekbench.com/GeekbenchAI-1.1.0-Linux.tar.gz";
+    hash = "sha256-0WwdisukTrKjGgmxJAs324vtwhyJ1oxFhWpd+GQ1CGA=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [
+    khronos-ocl-icd-loader
+    libgcc.lib
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/lib
+
+    for file in $(find . -type f); do
+      if [[ $file == *".so"* ]]; then
+        cp $file $out/lib
+      else
+        cp $file $out/bin
+      fi
+    done
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Cross-platform AI benchmark using real-world machine learning tasks to evaluate AI workload performance";
+    homepage = "https://www.geekbench.com/ai/";
+    mainProgram = "banff";
+    license = lib.licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+    ];
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
