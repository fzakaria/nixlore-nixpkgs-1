From: "aszlig" <aszlig@nix.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/systemd-confinement: Make / read-only
Date: Sat, 17 Feb 2024 19:00:55 +0000
Message-ID: <289593.patch.0a9cecc35a65@nixpkgs.nixlore.dev>
In-Reply-To: <289593@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593/commits/0a9cecc35a651a020f66a4cc2a8333e33558650d
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our more thorough parametrised tests uncovered that with the changes for
supporting DynamicUser, we now have the situation that for static users
the root directory within the confined environment is now writable for
the user in question.

This is obviously not what we want and I'd consider that a regression.
However while discussing this with @ju1m and my suggestion being to
set TemporaryFileSystem to "/" (as we had previously), they had an even
better idea[1]:

> The goal is to deny write access to / to non-root users,
>
>   * TemporaryFileSystem=/ gives us that through the ownership of / by
>     root (instead of the service's user inherited from
>     RuntimeDirectory=).
>   * ProtectSystem=strict gives us that by mounting / read-only (while
>     keeping its ownership to the service's user).
>
> To avoid the incompatibilities of TemporaryFileSystem=/ mentioned
> above, I suggest to mount / read-only in all cases with
> ReadOnlyPaths = [ "+/" ]:
>
>   ...
>
> I guess this would require at least two changes to the current tests:
>
>   1. to no longer expect root to be able to write to some paths (like
>      /bin) (at least not without first remounting / in read-write
>      mode).
>   2. to no longer expect non-root users to fail to write to certain
>      paths with a "permission denied" error code, but with a
>      "read-only file system" error code.

I like the solution with ReadOnlyPaths even more because it further
reduces the attack surface if the user is root. In chroot-only mode this
is especially useful, since if there are no other bind-mounted paths
involved in the unit configuration, the whole file system within the
confined environment is read-only.

[1]: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1586794215

Signed-off-by: aszlig <aszlig@nix.build>
---
 nixos/modules/security/systemd-confinement.nix |  1 +
 nixos/tests/systemd-confinement/default.nix    | 15 +++++++--------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/security/systemd-confinement.nix b/nixos/modules/security/systemd-confinement.nix
index ed33c41c79ae..fa58ea22f868 100644
--- a/nixos/modules/security/systemd-confinement.nix
+++ b/nixos/modules/security/systemd-confinement.nix
@@ -105,6 +105,7 @@ in {
         wantsAPIVFS = lib.mkDefault (config.confinement.mode == "full-apivfs");
       in lib.mkIf config.confinement.enable {
         serviceConfig = {
+          ReadOnlyPaths = [ "+/" ];
           RuntimeDirectory = [ "confinement/${mkPathSafeName name}" ];
           RootDirectory = lib.mkDefault "/run/confinement/${mkPathSafeName name}";
           InaccessiblePaths = [
diff --git a/nixos/tests/systemd-confinement/default.nix b/nixos/tests/systemd-confinement/default.nix
index 44a1f9ca195b..15d442d476b0 100644
--- a/nixos/tests/systemd-confinement/default.nix
+++ b/nixos/tests/systemd-confinement/default.nix
@@ -87,11 +87,11 @@ import ../make-test-python.nix {
           assert os.getgid() == 0
 
           assert_permissions({
-            'bin': Accessibility.WRITABLE,
-            'nix': Accessibility.WRITABLE,
-            'run': Accessibility.WRITABLE,
+            'bin': Accessibility.READABLE,
+            'nix': Accessibility.READABLE,
+            'run': Accessibility.READABLE,
             ${lib.optionalString privateTmp "'tmp': Accessibility.STICKY,"}
-            ${lib.optionalString privateTmp "'var': Accessibility.WRITABLE,"}
+            ${lib.optionalString privateTmp "'var': Accessibility.READABLE,"}
             ${lib.optionalString privateTmp "'var/tmp': Accessibility.STICKY,"}
           })
         '' else ''
@@ -120,8 +120,8 @@ import ../make-test-python.nix {
           assert os.getgid() == 0
 
           assert_permissions({
-            'bin': Accessibility.WRITABLE,
-            'nix': Accessibility.WRITABLE,
+            'bin': Accessibility.READABLE,
+            'nix': Accessibility.READABLE,
             ${lib.optionalString privateTmp "'tmp': Accessibility.STICKY,"}
             'run': Accessibility.WRITABLE,
 
@@ -129,7 +129,7 @@ import ../make-test-python.nix {
             'sys': Accessibility.SPECIAL,
             'dev': Accessibility.WRITABLE,
 
-            ${lib.optionalString privateTmp "'var': Accessibility.WRITABLE,"}
+            ${lib.optionalString privateTmp "'var': Accessibility.READABLE,"}
             ${lib.optionalString privateTmp "'var/tmp': Accessibility.STICKY,"}
           })
         '' else ''
@@ -144,7 +144,6 @@ import ../make-test-python.nix {
 
             'proc': Accessibility.SPECIAL,
             'sys': Accessibility.SPECIAL,
-
             'dev': Accessibility.SPECIAL,
             'dev/shm': Accessibility.STICKY,
             'dev/mqueue': Accessibility.STICKY,
