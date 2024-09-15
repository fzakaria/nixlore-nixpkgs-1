From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/doc: update `Installing` section
Date: Sun, 15 Sep 2024 07:50:55 +0000
Message-ID: <341995.patch.e4e537980e1b@nixpkgs.nixlore.dev>
In-Reply-To: <341995@nixpkgs.nixlore.dev>
References: <341995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341995/commits/e4e537980e1b3bbc19f76ac8dd9b6f549dfdca41
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mention how to set a user password right after installation.
Also don't suggest to use `useradd` to add users.
---
 .../manual/installation/installing.chapter.md | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index 9f3ff2ac6bac..edf305fb04b1 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -496,6 +496,14 @@ Use the following commands:
     Retype new password: ***
     ```
 
+    If you have a user account declared in your `configuration.nix`
+    and plan to log in using this user, you should set a password
+    before rebooting, e.g. for the `alice` user:
+
+    ```ShellSession
+    # nixos-enter --root /mnt -c 'passwd alice'
+    ```
+
     ::: {.note}
     For unattended installations, it is possible to use
     `nixos-install --no-root-passwd` in order to disable the password
@@ -515,15 +523,14 @@ Use the following commands:
     menu. This allows you to easily roll back to a previous
     configuration if something goes wrong.
 
-    You should log in and change the `root` password with `passwd`.
+    Use your declared user account to log in. If you didn’t
+    declare one, you should still be able to log in using
+    the `root` user.
 
-    You'll probably want to create some user accounts as well, which can
-    be done with `useradd`:
-
-    ```ShellSession
-    $ useradd -c 'Eelco Dolstra' -m eelco
-    $ passwd eelco
-    ```
+    Note that some graphical display managers like SDDM do not
+    allow `root` login by default so you might
+    need to switch to TTY. Head to [](#sec-user-management)
+    for more info regarding declaring user accounts.
 
     You may also want to install some software. This will be covered in
     [](#sec-package-management).
