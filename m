From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/35] gitlab-runner: move to by-name
Date: Thu, 25 Jul 2024 20:40:04 +0000
Message-ID: <329997.patch.009f33ce925c@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/009f33ce925c530ae0d42a9d4dc57cc4e0b0f954
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gi/gitlab-runner/fix-shell-path.patch     | 25 ++++++
 pkgs/by-name/gi/gitlab-runner/package.nix     | 75 +++++++++++++++++
 .../gi/gitlab-runner/remove-bash-test.patch   | 82 +++++++++++++++++++
 .../gitlab-runner/default.nix                 | 75 -----------------
 .../gitlab-runner/fix-shell-path.patch        | 25 ------
 .../gitlab-runner/remove-bash-test.patch      | 82 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 7 files changed, 182 insertions(+), 184 deletions(-)
 create mode 100644 pkgs/by-name/gi/gitlab-runner/fix-shell-path.patch
 create mode 100644 pkgs/by-name/gi/gitlab-runner/package.nix
 create mode 100644 pkgs/by-name/gi/gitlab-runner/remove-bash-test.patch
 delete mode 100644 pkgs/development/tools/continuous-integration/gitlab-runner/default.nix
 delete mode 100644 pkgs/development/tools/continuous-integration/gitlab-runner/fix-shell-path.patch
 delete mode 100644 pkgs/development/tools/continuous-integration/gitlab-runner/remove-bash-test.patch

diff --git a/pkgs/by-name/gi/gitlab-runner/fix-shell-path.patch b/pkgs/by-name/gi/gitlab-runner/fix-shell-path.patch
new file mode 100644
index 000000000000..b70b95e7be0b
--- /dev/null
+++ b/pkgs/by-name/gi/gitlab-runner/fix-shell-path.patch
@@ -0,0 +1,25 @@
+diff --git a/shells/bash.go b/shells/bash.go
+index 18d608445..f158ffc0b 100644
+--- a/shells/bash.go
++++ b/shells/bash.go
+@@ -3,6 +3,7 @@ package shells
+ import (
+ 	"bytes"
+ 	"fmt"
++	"os/exec"
+ 	"path"
+ 	"runtime"
+ 	"strconv"
+@@ -307,7 +308,11 @@ func (b *BashShell) GetConfiguration(info common.ShellScriptInfo) (*common.Shell
+
+ 	script.Command = "su"
+ 	if runtime.GOOS == OSLinux {
+-		script.Arguments = []string{"-s", "/bin/" + b.Shell, info.User, "-c", script.CmdLine}
++		shellPath, err := exec.LookPath(b.Shell)
++		if err != nil {
++			shellPath = "/bin/" + b.Shell
++		}
++		script.Arguments = []string{"-s", shellPath, info.User, "-c", script.CmdLine}
+ 	} else {
+ 		script.Arguments = []string{info.User, "-c", script.CmdLine}
+ 	}
diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
new file mode 100644
index 000000000000..a4806b80c244
--- /dev/null
+++ b/pkgs/by-name/gi/gitlab-runner/package.nix
@@ -0,0 +1,75 @@
+{ lib, buildGoModule, fetchFromGitLab, bash }:
+
+let
+  version = "17.2.0";
+in
+buildGoModule rec {
+  inherit version;
+  pname = "gitlab-runner";
+
+  commonPackagePath = "gitlab.com/gitlab-org/gitlab-runner/common";
+  ldflags = [
+    "-X ${commonPackagePath}.NAME=gitlab-runner"
+    "-X ${commonPackagePath}.VERSION=${version}"
+    "-X ${commonPackagePath}.REVISION=v${version}"
+  ];
+
+  # For patchShebangs
+  buildInputs = [ bash ];
+
+  vendorHash = "sha256-1MwHss76apA9KoFhEU6lYiUACrPMGYzjhds6nTyNuJI=";
+
+  src = fetchFromGitLab {
+    owner = "gitlab-org";
+    repo = "gitlab-runner";
+    rev = "v${version}";
+    hash = "sha256-a2Igy4DS3fYTvPW1vvDrH/DjMQ4lG9cm/P3mFr+y9s4=";
+  };
+
+  patches = [
+    ./fix-shell-path.patch
+    ./remove-bash-test.patch
+  ];
+
+  prePatch = ''
+    # Remove some tests that can't work during a nix build
+
+    # Requires to run in a git repo
+    sed -i "s/func TestCacheArchiverAddingUntrackedFiles/func OFF_TestCacheArchiverAddingUntrackedFiles/" commands/helpers/file_archiver_test.go
+    sed -i "s/func TestCacheArchiverAddingUntrackedUnicodeFiles/func OFF_TestCacheArchiverAddingUntrackedUnicodeFiles/" commands/helpers/file_archiver_test.go
+
+    # No writable developer environment
+    rm common/build_test.go
+    rm common/build_settings_test.go
+    rm executors/custom/custom_test.go
+
+    # No docker during build
+    rm executors/docker/terminal_test.go
+    rm executors/docker/docker_test.go
+    rm helpers/docker/auth/auth_test.go
+    rm executors/docker/services_test.go
+  '';
+
+  excludedPackages = [
+    # CI helper script for pushing images to Docker and ECR registries
+    # https://gitlab.com/gitlab-org/gitlab-runner/-/merge_requests/4139
+    "./scripts/sync-docker-images"
+  ];
+
+  postInstall = ''
+    install packaging/root/usr/share/gitlab-runner/clear-docker-cache $out/bin
+  '';
+
+  preCheck = ''
+    # Make the tests pass outside of GitLab CI
+    export CI=0
+  '';
+
+  meta = with lib; {
+    description = "GitLab Runner the continuous integration executor of GitLab";
+    license = licenses.mit;
+    homepage = "https://docs.gitlab.com/runner/";
+    platforms = platforms.unix ++ platforms.darwin;
+    maintainers = with maintainers; [ bachp zimbatm ] ++ teams.gitlab.members;
+  };
+}
diff --git a/pkgs/by-name/gi/gitlab-runner/remove-bash-test.patch b/pkgs/by-name/gi/gitlab-runner/remove-bash-test.patch
new file mode 100644
index 000000000000..6f27ef71c957
--- /dev/null
+++ b/pkgs/by-name/gi/gitlab-runner/remove-bash-test.patch
@@ -0,0 +1,82 @@
+diff --git a/shells/bash_test.go b/shells/bash_test.go
+index 9ed9e65ff..02b6e6d5f 100644
+--- a/shells/bash_test.go
++++ b/shells/bash_test.go
+@@ -4,11 +4,9 @@ package shells
+ 
+ import (
+ 	"path"
+-	"runtime"
+ 	"testing"
+ 
+ 	"github.com/stretchr/testify/assert"
+-	"github.com/stretchr/testify/require"
+ 	"gitlab.com/gitlab-org/gitlab-runner/common"
+ )
+ 
+@@ -90,65 +88,6 @@ func TestBash_CheckForErrors(t *testing.T) {
+ 	}
+ }
+ 
+-func TestBash_GetConfiguration(t *testing.T) {
+-	tests := map[string]struct {
+-		info common.ShellScriptInfo
+-		cmd  string
+-		args []string
+-		os   string
+-	}{
+-		`bash`: {
+-			info: common.ShellScriptInfo{Shell: "bash", Type: common.NormalShell},
+-			cmd:  "bash",
+-		},
+-		`bash -l`: {
+-			info: common.ShellScriptInfo{Shell: "bash", Type: common.LoginShell},
+-			cmd:  "bash",
+-			args: []string{"-l"},
+-		},
+-		`su -s /bin/bash foobar -c bash`: {
+-			info: common.ShellScriptInfo{Shell: "bash", User: "foobar", Type: common.NormalShell},
+-			cmd:  "su",
+-			args: []string{"-s", "/bin/bash", "foobar", "-c", "bash"},
+-			os:   OSLinux,
+-		},
+-		`su -s /bin/bash foobar -c $'bash -l'`: {
+-			info: common.ShellScriptInfo{Shell: "bash", User: "foobar", Type: common.LoginShell},
+-			cmd:  "su",
+-			args: []string{"-s", "/bin/bash", "foobar", "-c", "bash -l"},
+-			os:   OSLinux,
+-		},
+-		`su -s /bin/sh foobar -c $'sh -l'`: {
+-			info: common.ShellScriptInfo{Shell: "sh", User: "foobar", Type: common.LoginShell},
+-			cmd:  "su",
+-			args: []string{"-s", "/bin/sh", "foobar", "-c", "sh -l"},
+-			os:   OSLinux,
+-		},
+-		`su foobar -c $'bash -l'`: {
+-			info: common.ShellScriptInfo{Shell: "bash", User: "foobar", Type: common.LoginShell},
+-			cmd:  "su",
+-			args: []string{"foobar", "-c", "bash -l"},
+-			os:   "darwin",
+-		},
+-	}
+-
+-	for tn, tc := range tests {
+-		t.Run(tn, func(t *testing.T) {
+-			if tc.os != "" && tc.os != runtime.GOOS {
+-				t.Skipf("test only runs on %s", tc.os)
+-			}
+-
+-			sh := BashShell{Shell: tc.info.Shell}
+-			config, err := sh.GetConfiguration(tc.info)
+-			require.NoError(t, err)
+-
+-			assert.Equal(t, tc.cmd, config.Command)
+-			assert.Equal(t, tc.args, config.Arguments)
+-			assert.Equal(t, tn, config.CmdLine)
+-		})
+-	}
+-}
+-
+ func Test_BashWriter_isTmpFile(t *testing.T) {
+ 	tmpDir := "/foo/bar"
+ 	bw := BashWriter{TemporaryPath: tmpDir}
diff --git a/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix b/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix
deleted file mode 100644
index a4806b80c244..000000000000
--- a/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{ lib, buildGoModule, fetchFromGitLab, bash }:
-
-let
-  version = "17.2.0";
-in
-buildGoModule rec {
-  inherit version;
-  pname = "gitlab-runner";
-
-  commonPackagePath = "gitlab.com/gitlab-org/gitlab-runner/common";
-  ldflags = [
-    "-X ${commonPackagePath}.NAME=gitlab-runner"
-    "-X ${commonPackagePath}.VERSION=${version}"
-    "-X ${commonPackagePath}.REVISION=v${version}"
-  ];
-
-  # For patchShebangs
-  buildInputs = [ bash ];
-
-  vendorHash = "sha256-1MwHss76apA9KoFhEU6lYiUACrPMGYzjhds6nTyNuJI=";
-
-  src = fetchFromGitLab {
-    owner = "gitlab-org";
-    repo = "gitlab-runner";
-    rev = "v${version}";
-    hash = "sha256-a2Igy4DS3fYTvPW1vvDrH/DjMQ4lG9cm/P3mFr+y9s4=";
-  };
-
-  patches = [
-    ./fix-shell-path.patch
-    ./remove-bash-test.patch
-  ];
-
-  prePatch = ''
-    # Remove some tests that can't work during a nix build
-
-    # Requires to run in a git repo
-    sed -i "s/func TestCacheArchiverAddingUntrackedFiles/func OFF_TestCacheArchiverAddingUntrackedFiles/" commands/helpers/file_archiver_test.go
-    sed -i "s/func TestCacheArchiverAddingUntrackedUnicodeFiles/func OFF_TestCacheArchiverAddingUntrackedUnicodeFiles/" commands/helpers/file_archiver_test.go
-
-    # No writable developer environment
-    rm common/build_test.go
-    rm common/build_settings_test.go
-    rm executors/custom/custom_test.go
-
-    # No docker during build
-    rm executors/docker/terminal_test.go
-    rm executors/docker/docker_test.go
-    rm helpers/docker/auth/auth_test.go
-    rm executors/docker/services_test.go
-  '';
-
-  excludedPackages = [
-    # CI helper script for pushing images to Docker and ECR registries
-    # https://gitlab.com/gitlab-org/gitlab-runner/-/merge_requests/4139
-    "./scripts/sync-docker-images"
-  ];
-
-  postInstall = ''
-    install packaging/root/usr/share/gitlab-runner/clear-docker-cache $out/bin
-  '';
-
-  preCheck = ''
-    # Make the tests pass outside of GitLab CI
-    export CI=0
-  '';
-
-  meta = with lib; {
-    description = "GitLab Runner the continuous integration executor of GitLab";
-    license = licenses.mit;
-    homepage = "https://docs.gitlab.com/runner/";
-    platforms = platforms.unix ++ platforms.darwin;
-    maintainers = with maintainers; [ bachp zimbatm ] ++ teams.gitlab.members;
-  };
-}
diff --git a/pkgs/development/tools/continuous-integration/gitlab-runner/fix-shell-path.patch b/pkgs/development/tools/continuous-integration/gitlab-runner/fix-shell-path.patch
deleted file mode 100644
index b70b95e7be0b..000000000000
--- a/pkgs/development/tools/continuous-integration/gitlab-runner/fix-shell-path.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/shells/bash.go b/shells/bash.go
-index 18d608445..f158ffc0b 100644
---- a/shells/bash.go
-+++ b/shells/bash.go
-@@ -3,6 +3,7 @@ package shells
- import (
- 	"bytes"
- 	"fmt"
-+	"os/exec"
- 	"path"
- 	"runtime"
- 	"strconv"
-@@ -307,7 +308,11 @@ func (b *BashShell) GetConfiguration(info common.ShellScriptInfo) (*common.Shell
-
- 	script.Command = "su"
- 	if runtime.GOOS == OSLinux {
--		script.Arguments = []string{"-s", "/bin/" + b.Shell, info.User, "-c", script.CmdLine}
-+		shellPath, err := exec.LookPath(b.Shell)
-+		if err != nil {
-+			shellPath = "/bin/" + b.Shell
-+		}
-+		script.Arguments = []string{"-s", shellPath, info.User, "-c", script.CmdLine}
- 	} else {
- 		script.Arguments = []string{info.User, "-c", script.CmdLine}
- 	}
diff --git a/pkgs/development/tools/continuous-integration/gitlab-runner/remove-bash-test.patch b/pkgs/development/tools/continuous-integration/gitlab-runner/remove-bash-test.patch
deleted file mode 100644
index 6f27ef71c957..000000000000
--- a/pkgs/development/tools/continuous-integration/gitlab-runner/remove-bash-test.patch
+++ /dev/null
@@ -1,82 +0,0 @@
-diff --git a/shells/bash_test.go b/shells/bash_test.go
-index 9ed9e65ff..02b6e6d5f 100644
---- a/shells/bash_test.go
-+++ b/shells/bash_test.go
-@@ -4,11 +4,9 @@ package shells
- 
- import (
- 	"path"
--	"runtime"
- 	"testing"
- 
- 	"github.com/stretchr/testify/assert"
--	"github.com/stretchr/testify/require"
- 	"gitlab.com/gitlab-org/gitlab-runner/common"
- )
- 
-@@ -90,65 +88,6 @@ func TestBash_CheckForErrors(t *testing.T) {
- 	}
- }
- 
--func TestBash_GetConfiguration(t *testing.T) {
--	tests := map[string]struct {
--		info common.ShellScriptInfo
--		cmd  string
--		args []string
--		os   string
--	}{
--		`bash`: {
--			info: common.ShellScriptInfo{Shell: "bash", Type: common.NormalShell},
--			cmd:  "bash",
--		},
--		`bash -l`: {
--			info: common.ShellScriptInfo{Shell: "bash", Type: common.LoginShell},
--			cmd:  "bash",
--			args: []string{"-l"},
--		},
--		`su -s /bin/bash foobar -c bash`: {
--			info: common.ShellScriptInfo{Shell: "bash", User: "foobar", Type: common.NormalShell},
--			cmd:  "su",
--			args: []string{"-s", "/bin/bash", "foobar", "-c", "bash"},
--			os:   OSLinux,
--		},
--		`su -s /bin/bash foobar -c $'bash -l'`: {
--			info: common.ShellScriptInfo{Shell: "bash", User: "foobar", Type: common.LoginShell},
--			cmd:  "su",
--			args: []string{"-s", "/bin/bash", "foobar", "-c", "bash -l"},
--			os:   OSLinux,
--		},
--		`su -s /bin/sh foobar -c $'sh -l'`: {
--			info: common.ShellScriptInfo{Shell: "sh", User: "foobar", Type: common.LoginShell},
--			cmd:  "su",
--			args: []string{"-s", "/bin/sh", "foobar", "-c", "sh -l"},
--			os:   OSLinux,
--		},
--		`su foobar -c $'bash -l'`: {
--			info: common.ShellScriptInfo{Shell: "bash", User: "foobar", Type: common.LoginShell},
--			cmd:  "su",
--			args: []string{"foobar", "-c", "bash -l"},
--			os:   "darwin",
--		},
--	}
--
--	for tn, tc := range tests {
--		t.Run(tn, func(t *testing.T) {
--			if tc.os != "" && tc.os != runtime.GOOS {
--				t.Skipf("test only runs on %s", tc.os)
--			}
--
--			sh := BashShell{Shell: tc.info.Shell}
--			config, err := sh.GetConfiguration(tc.info)
--			require.NoError(t, err)
--
--			assert.Equal(t, tc.cmd, config.Command)
--			assert.Equal(t, tc.args, config.Arguments)
--			assert.Equal(t, tn, config.CmdLine)
--		})
--	}
--}
--
- func Test_BashWriter_isTmpFile(t *testing.T) {
- 	tmpDir := "/foo/bar"
- 	bw := BashWriter{TemporaryPath: tmpDir}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99d8d8250a7b..a7212c7bbb7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8200,8 +8200,6 @@ with pkgs;
 
   gitlab-pages = callPackage ../applications/version-management/gitlab/gitlab-pages { };
 
-  gitlab-runner = callPackage ../development/tools/continuous-integration/gitlab-runner { };
-
   gitlab-shell = callPackage ../applications/version-management/gitlab/gitlab-shell { };
 
   gitlab-triage = callPackage ../applications/version-management/gitlab-triage { };
