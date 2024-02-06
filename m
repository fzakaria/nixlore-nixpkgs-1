From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tor: replace long comment with a link to upstream bugtracker
Date: Tue, 06 Feb 2024 19:00:24 +0000
Message-ID: <286792.patch.bbe7193ab062@nixpkgs.nixlore.dev>
In-Reply-To: <286792@nixpkgs.nixlore.dev>
References: <286792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286792/commits/bbe7193ab0624808cd3263e590b739bb8cfb9e90
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/tor/default.nix | 24 ++----------------------
 1 file changed, 2 insertions(+), 22 deletions(-)

diff --git a/pkgs/tools/security/tor/default.nix b/pkgs/tools/security/tor/default.nix
index a3164ffb6ffe..050894307503 100644
--- a/pkgs/tools/security/tor/default.nix
+++ b/pkgs/tools/security/tor/default.nix
@@ -70,28 +70,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  # disable tests on linux aarch32, the following tests fail there:
-  # sandbox/is_active: [forking] Feb 06 17:43:14.224 [err] install_syscall_filter(): Bug: (Sandbox) failed to load: -125 (Operation canceled)! Are you sure that your kernel has seccomp2 support? The sandbox won't work without it. (on Tor 0.4.8.10 )
-  #   FAIL src/test/test_sandbox.c:146: assert(sandbox_is_active())
-  #   [is_active FAILED]
-  # sandbox/open_filename: [forking] Feb 06 17:43:14.279 [err] install_syscall_filter(): Bug: (Sandbox) failed to load: -125 (Operation canceled)! Are you sure that your kernel has seccomp2 support? The sandbox won't work without it. (on Tor 0.4.8.10 )
-  #   FAIL src/test/test_sandbox.c:170: assert(fd OP_EQ -1): 9 vs -1
-  #   [open_filename FAILED]
-  # sandbox/opendir_dirname: [forking] Feb 06 17:43:14.343 [err] install_syscall_filter(): Bug: (Sandbox) failed to load: -125 (Operation canceled)! Are you sure that your kernel has seccomp2 support? The sandbox won't work without it. (on Tor 0.4.8.10 )
-  #   FAIL src/test/test_sandbox.c:271: assert(dir OP_EQ NULL): 0xdf8300 vs (nil)
-  #   [opendir_dirname FAILED]
-  # sandbox/openat_filename: [forking] Feb 06 17:43:14.400 [err] install_syscall_filter(): Bug: (Sandbox) failed to load: -125 (Operation canceled)! Are you sure that your kernel has seccomp2 support? The sandbox won't work without it. (on Tor 0.4.8.10 )
-  #   FAIL src/test/test_sandbox.c:249: assert(fd OP_EQ -1): 9 vs -1
-  #   [openat_filename FAILED]
-  # sandbox/chmod_filename: [forking] Feb 06 17:43:14.493 [err] install_syscall_filter(): Bug: (Sandbox) failed to load: -125 (Operation canceled)! Are you sure that your kernel has seccomp2 support? The sandbox won't work without it. (on Tor 0.4.8.10 )
-  #   FAIL src/test/test_sandbox.c:190: assert(rc OP_EQ -1): 0 vs -1
-  #   [chmod_filename FAILED]
-  # sandbox/chown_filename: [forking] Feb 06 17:43:14.561 [err] install_syscall_filter(): Bug: (Sandbox) failed to load: -125 (Operation canceled)! Are you sure that your kernel has seccomp2 support? The sandbox won't work without it. (on Tor 0.4.8.10 )
-  #   FAIL src/test/test_sandbox.c:208: assert(rc OP_EQ -1): 0 vs -1
-  #   [chown_filename FAILED]
-  # sandbox/rename_filename: [forking] Feb 06 17:43:14.629 [err] install_syscall_filter(): Bug: (Sandbox) failed to load: -125 (Operation canceled)! Are you sure that your kernel has seccomp2 support? The sandbox won't work without it. (on Tor 0.4.8.10 )
-  #   FAIL src/test/test_sandbox.c:228: assert(rc OP_EQ -1): 0 vs -1
-  #   [rename_filename FAILED]
+  # disable tests on linux aarch32
+  # https://gitlab.torproject.org/tpo/core/tor/-/issues/40912
   doCheck = !(stdenv.isLinux && stdenv.isAarch32);
 
   postInstall = ''
