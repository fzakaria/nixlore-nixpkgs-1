From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFHSEnv: void ldconfig warnings
Date: Mon, 25 Nov 2024 19:01:01 +0000
Message-ID: <359080.patch.756c907d41e8@nixpkgs.nixlore.dev>
In-Reply-To: <359080@nixpkgs.nixlore.dev>
References: <359080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359080/commits/756c907d41e8d0ee3a8a7828565e10afbfbe6837
X-GitHub-Login: FredeHoey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-fhsenv-bubblewrap/container-init.cc              | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/container-init.cc b/pkgs/build-support/build-fhsenv-bubblewrap/container-init.cc
index 351e92477a08..82c1cb57ed5a 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/container-init.cc
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/container-init.cc
@@ -1,5 +1,6 @@
 #include <fstream>
 
+#include <fcntl.h>
 #include <spawn.h>
 #include <string.h>
 #include <unistd.h>
@@ -34,11 +35,15 @@ int main(int, const char *argv[]) {
   pid_t pid;
   const char *ldconfig_argv[] = {"/bin/ldconfig", NULL};
   char *ldconfig_envp[] = {NULL};
-  if ((e = posix_spawn(&pid, ldconfig_argv[0], NULL, NULL,
+  posix_spawn_file_actions_t action;
+  posix_spawn_file_actions_init(&action);
+  posix_spawn_file_actions_addopen (&action, STDERR_FILENO, "/dev/null", O_WRONLY|O_APPEND, 0);
+  if ((e = posix_spawn(&pid, ldconfig_argv[0], &action, NULL,
                        (char *const *)ldconfig_argv, ldconfig_envp))) {
     fprintf(stderr, "Failed to run ldconfig: %s\n", strerror(e));
     return 1;
   }
+  posix_spawn_file_actions_destroy(&action);
 
   int status;
   if (waitpid(pid, &status, 0) == -1) {
