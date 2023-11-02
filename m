From: "Abhishek Mukherjee" <34828+abhishekmukherg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add container-diff
Date: Thu, 02 Nov 2023 22:01:32 +0000
Message-ID: <265097.patch.daaa9c403b75@nixpkgs.nixlore.dev>
In-Reply-To: <265097@nixpkgs.nixlore.dev>
References: <265097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265097/commits/daaa9c403b751f1ded425d4ff37586774321a7b4
X-GitHub-Login: abhishekmukherg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds [container-diff][1], which helps to find differences between
docker containers

[1]: https://github.com/GoogleContainerTools/container-diff
---
 .../tools/container-diff/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/tools/container-diff/default.nix

diff --git a/pkgs/development/tools/container-diff/default.nix b/pkgs/development/tools/container-diff/default.nix
new file mode 100644
index 000000000000..153770983506
--- /dev/null
+++ b/pkgs/development/tools/container-diff/default.nix
@@ -0,0 +1,37 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+
+buildGoModule rec {
+  pname = "container-diff";
+  version = "0.17.0";
+
+  src = fetchFromGitHub {
+    owner = "GoogleContainerTools";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-4sk6DqScaNf0tMZQ6Hj40ZEklFTUFwAkN63v67nUFn8=";
+  };
+
+  vendorSha256 = null;
+
+  preCheck = ''
+    # Tests require being able to write to the home directory
+    export HOME="$TMPDIR/home"
+    mkdir "$HOME"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    dir="$GOPATH/bin"
+    cp $dir/container-diff $out/bin/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/GoogleContainerTools/container-diff";
+    description = "A tool for analyzing and comparing container images";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b1a53d77944..d8dfb4ff381a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -543,6 +543,8 @@ with pkgs;
 
   conserver = callPackage ../tools/misc/conserver { };
 
+  container-diff = callPackage ../development/tools/container-diff { };
+
   containerlab = callPackage ../tools/networking/containerlab { };
 
   containerpilot = callPackage ../applications/networking/cluster/containerpilot { };
