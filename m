From: "sysraccoon" <sysraccoon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] interception-tools: apply patch that fix udevmon
Date: Sat, 25 May 2024 18:04:31 +0000
Message-ID: <314654.patch.729b61a8d077@nixpkgs.nixlore.dev>
In-Reply-To: <314654@nixpkgs.nixlore.dev>
References: <314654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314654/commits/729b61a8d07759b47df6a54fe23e253e7284ee9c
X-GitHub-Login: sysraccoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #126681.
---
 .../interception-tools/default.nix            |  3 ++
 .../interception-tools-udevmon-path-fix.patch | 28 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/interception-tools/interception-tools-udevmon-path-fix.patch

diff --git a/pkgs/tools/inputmethods/interception-tools/default.nix b/pkgs/tools/inputmethods/interception-tools/default.nix
index d8545c391284..36e311025bd0 100644
--- a/pkgs/tools/inputmethods/interception-tools/default.nix
+++ b/pkgs/tools/inputmethods/interception-tools/default.nix
@@ -22,6 +22,9 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
+    # Fix PATH forwarding to child processes.
+    # See #126681 issue for more information
+    ./interception-tools-udevmon-path-fix.patch
     (fetchpatch {
       name = "Bump-CMake-minimum-version-to-3.10";
       url = "https://gitlab.com/interception/linux/tools/-/commit/110c9b39b54eae9acd16fa6d64539ce9886b5684.patch";
diff --git a/pkgs/tools/inputmethods/interception-tools/interception-tools-udevmon-path-fix.patch b/pkgs/tools/inputmethods/interception-tools/interception-tools-udevmon-path-fix.patch
new file mode 100644
index 000000000000..2f2062c3f49a
--- /dev/null
+++ b/pkgs/tools/inputmethods/interception-tools/interception-tools-udevmon-path-fix.patch
@@ -0,0 +1,28 @@
+diff --git a/udevmon.cpp b/udevmon.cpp
+index 70a28be..60fcbe2 100644
+--- a/udevmon.cpp
++++ b/udevmon.cpp
+@@ -101,7 +101,11 @@ struct cmd {
+                     for (size_t j = 0; j < cmds[i].size(); ++j)
+                         command[j] = const_cast<char *>(cmds[i][j].c_str());
+                     command[cmds[i].size()] = nullptr;
+-                    char *environment[]     = {nullptr};
++                    std::string path_env = "PATH=";
++                    path_env += std::getenv("PATH");
++                    char *environment[]     = {
++                        const_cast<char *>(path_env.c_str()),
++                        nullptr};
+                     setpgid(0, 0);
+                     execvpe(command[0], command.get(), environment);
+                     std::string e = "exec failed for \"";
+@@ -348,7 +352,10 @@ struct job {
+                         command[j] = const_cast<char *>(cmds[i][j].c_str());
+                     command[cmds[i].size()] = nullptr;
+                     std::string variables   = "DEVNODE=" + devnode;
++                    std::string path_env = "PATH=";
++                    path_env += std::getenv("PATH");
+                     char *environment[]     = {
++                        const_cast<char *>(path_env.c_str()),
+                         const_cast<char *>(variables.c_str()), nullptr};
+                     setpgid(0, 0);
+                     execvpe(command[0], command.get(), environment);
