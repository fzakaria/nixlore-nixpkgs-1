From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] git-fast-export: move to by-name
Date: Mon, 04 Nov 2024 09:12:31 +0000
Message-ID: <353612.patch.a36cf528f764@nixpkgs.nixlore.dev>
In-Reply-To: <353612@nixpkgs.nixlore.dev>
References: <353612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353612/commits/a36cf528f76468419d6e7df22ad652607b21e195
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fast-export/default.nix                   | 67 -------------------
 pkgs/by-name/gi/git-fast-export/package.nix   | 67 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 67 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/applications/version-management/fast-export/default.nix
 create mode 100644 pkgs/by-name/gi/git-fast-export/package.nix

diff --git a/pkgs/applications/version-management/fast-export/default.nix b/pkgs/applications/version-management/fast-export/default.nix
deleted file mode 100644
index a4d9c030c9b4..000000000000
--- a/pkgs/applications/version-management/fast-export/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{lib, stdenv, fetchFromGitHub, git, mercurial, makeWrapper}:
-
-stdenv.mkDerivation rec {
-  pname = "fast-export";
-  version = "221024";
-
-  src = fetchFromGitHub {
-    owner = "frej";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-re8iXM8s+TD35UGKalq2kVn8fx68fsnUC7Yo+/DQ9SM=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [mercurial.python mercurial];
-
-  installPhase = ''
-    binPath=$out/bin
-    libexecPath=$out/libexec/${pname}
-    sitepackagesPath=$out/${mercurial.python.sitePackages}
-    mkdir -p $binPath $libexecPath $sitepackagesPath
-
-    # Patch shell scripts so they can execute the Python scripts
-    sed -i "s|ROOT=.*|ROOT=$libexecPath|" *.sh
-
-    mv hg-fast-export.sh hg-reset.sh $binPath
-    mv hg-fast-export.py hg-reset.py $libexecPath
-    mv hg2git.py pluginloader plugins $sitepackagesPath
-
-    for script in $out/bin/*.sh; do
-      wrapProgram $script \
-        --prefix PATH : "${git}/bin":"${mercurial.python}/bin":$libexec \
-        --prefix PYTHONPATH : "${mercurial}/${mercurial.python.sitePackages}":$sitepackagesPath
-    done
-  '';
-
-  doInstallCheck = true;
-  # deliberately not adding git or hg into nativeInstallCheckInputs - package should
-  # be able to work without them in runtime env
-  installCheckPhase = ''
-    mkdir repo-hg
-    pushd repo-hg
-    ${mercurial}/bin/hg init
-    echo foo > bar
-    ${mercurial}/bin/hg add bar
-    ${mercurial}/bin/hg commit --message "baz"
-    popd
-
-    mkdir repo-git
-    pushd repo-git
-    ${git}/bin/git init
-    ${git}/bin/git config core.ignoreCase false  # for darwin
-    $out/bin/hg-fast-export.sh -r ../repo-hg/ --hg-hash
-    for s in "foo" "bar" "baz" ; do
-      (${git}/bin/git show | grep $s > /dev/null) && echo $s found
-    done
-    popd
-  '';
-
-  meta = with lib; {
-    description = "Import mercurial into git";
-    homepage = "https://repo.or.cz/w/fast-export.git";
-    license = licenses.gpl2;
-    maintainers = [ maintainers.koral ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/gi/git-fast-export/package.nix b/pkgs/by-name/gi/git-fast-export/package.nix
new file mode 100644
index 000000000000..a4d9c030c9b4
--- /dev/null
+++ b/pkgs/by-name/gi/git-fast-export/package.nix
@@ -0,0 +1,67 @@
+{lib, stdenv, fetchFromGitHub, git, mercurial, makeWrapper}:
+
+stdenv.mkDerivation rec {
+  pname = "fast-export";
+  version = "221024";
+
+  src = fetchFromGitHub {
+    owner = "frej";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-re8iXM8s+TD35UGKalq2kVn8fx68fsnUC7Yo+/DQ9SM=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [mercurial.python mercurial];
+
+  installPhase = ''
+    binPath=$out/bin
+    libexecPath=$out/libexec/${pname}
+    sitepackagesPath=$out/${mercurial.python.sitePackages}
+    mkdir -p $binPath $libexecPath $sitepackagesPath
+
+    # Patch shell scripts so they can execute the Python scripts
+    sed -i "s|ROOT=.*|ROOT=$libexecPath|" *.sh
+
+    mv hg-fast-export.sh hg-reset.sh $binPath
+    mv hg-fast-export.py hg-reset.py $libexecPath
+    mv hg2git.py pluginloader plugins $sitepackagesPath
+
+    for script in $out/bin/*.sh; do
+      wrapProgram $script \
+        --prefix PATH : "${git}/bin":"${mercurial.python}/bin":$libexec \
+        --prefix PYTHONPATH : "${mercurial}/${mercurial.python.sitePackages}":$sitepackagesPath
+    done
+  '';
+
+  doInstallCheck = true;
+  # deliberately not adding git or hg into nativeInstallCheckInputs - package should
+  # be able to work without them in runtime env
+  installCheckPhase = ''
+    mkdir repo-hg
+    pushd repo-hg
+    ${mercurial}/bin/hg init
+    echo foo > bar
+    ${mercurial}/bin/hg add bar
+    ${mercurial}/bin/hg commit --message "baz"
+    popd
+
+    mkdir repo-git
+    pushd repo-git
+    ${git}/bin/git init
+    ${git}/bin/git config core.ignoreCase false  # for darwin
+    $out/bin/hg-fast-export.sh -r ../repo-hg/ --hg-hash
+    for s in "foo" "bar" "baz" ; do
+      (${git}/bin/git show | grep $s > /dev/null) && echo $s found
+    done
+    popd
+  '';
+
+  meta = with lib; {
+    description = "Import mercurial into git";
+    homepage = "https://repo.or.cz/w/fast-export.git";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.koral ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3756a72b7c3f..299f943cb2d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2227,8 +2227,6 @@ with pkgs;
 
   git-fame = callPackage ../applications/version-management/git-fame { };
 
-  git-fast-export = callPackage ../applications/version-management/fast-export { };
-
   git-fire = callPackage ../applications/version-management/git-fire { };
 
   git-ftp = callPackage ../applications/version-management/git-ftp { };
