From: "mr360" <qd0097@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] devcontainers-cli: init at 0.54.1
Date: Fri, 01 Dec 2023 09:58:46 +0000
Message-ID: <271392.patch.b411525bacd7@nixpkgs.nixlore.dev>
In-Reply-To: <271392@nixpkgs.nixlore.dev>
References: <271392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271392/commits/b411525bacd7ddf5a9031e4bb1c2a1b9b9ff9d3a
X-GitHub-Login: mr360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../tools/devcontainers-cli/default.nix       | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/tools/devcontainers-cli/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 445aed56fe88..bfa51ed9b7ec 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12353,6 +12353,12 @@
     githubId = 2072185;
     name = "Marc Scholten";
   };
+  mr360 = {
+    email = "mr360@users.noreply.github.com";
+    github = "mr360";
+    githubId = 6275600;
+    name = "MrMe360";
+  };
   mrcjkb = {
     email = "marc@jakobi.dev";
     matrix = "@mrcjk:matrix.org";
diff --git a/pkgs/development/tools/devcontainers-cli/default.nix b/pkgs/development/tools/devcontainers-cli/default.nix
new file mode 100644
index 000000000000..8501c49d2547
--- /dev/null
+++ b/pkgs/development/tools/devcontainers-cli/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  nodejs_18
+}:
+let 
+  pname = "devcontainers-cli";
+  version = "0.54.1";
+  hash = "sha256-L6sVDmKuFmrf9Bm9M54ABmmWFVB8ZlqU+5gAeITBS1Q=";
+in
+stdenv.mkDerivation {
+  inherit pname version;
+  
+  src = fetchzip {
+    inherit hash;
+    url = "https://registry.npmjs.org/@devcontainers/cli/-/cli-${version}.tgz";
+  };
+
+  nativeBuildInputs = [ ];
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -a "$src/." "$out"
+    rm devcontainer.js
+  '';
+
+  postFixup = ''
+    cat <<EOF > $out/bin/devcontainer
+    #!${nodejs_18}/bin/node
+      require('$out/dist/spec-node/devContainersSpecCLI');
+    EOF
+
+    chmod a+x $out/bin/devcontainer
+  '';
+
+  meta = with lib; {
+    homepage = "https://containers.dev";
+    description = "A reference implementation for the specification that \
+      can create and configure a dev container from a devcontainer.json";
+    license = licenses.mit;
+    platforms = lib.intersectLists (lib.platforms.linux) (lib.platforms.x86_64);
+    maintainers = with maintainers; [ mr360 ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1e58678e913..076470f22ff3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1766,6 +1766,8 @@ with pkgs;
 
   davinci-resolve-studio = callPackage ../applications/video/davinci-resolve { studioVariant = true; };
 
+  devcontainers-cli = callPackage ../development/tools/devcontainers-cli { };
+
   dolbybcsoftwaredecode = callPackage ../applications/audio/dolbybcsoftwaredecode { };
 
   donkey = callPackage ../tools/security/donkey { };
