From: "name_snrl" <Demogorgon-74@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: remove the suggestion of imperative user management
Date: Sun, 15 Sep 2024 16:47:47 +0000
Message-ID: <342105.patch.75faf3981534@nixpkgs.nixlore.dev>
In-Reply-To: <342105@nixpkgs.nixlore.dev>
References: <342105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342105/commits/75faf398153436bb9c1746a2742503b3cac299fa
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS is positioned as a declarative distribution, the sections on
package and user management primarily recommend a declarative approach.
But for some reason the install section suggests adding a users
imperatively. I don't think it's a good idea to recommend that newcomers
add users using the `useradd` command immediately after installation.

Related: #97422
---
 .../manual/installation/installing.chapter.md   | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index 9f3ff2ac6bac..c726463431e5 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -515,18 +515,19 @@ Use the following commands:
     menu. This allows you to easily roll back to a previous
     configuration if something goes wrong.
 
-    You should log in and change the `root` password with `passwd`.
-
-    You'll probably want to create some user accounts as well, which can
-    be done with `useradd`:
+    As mentioned in `configuration.nix` you must set passwords for declared
+    users using `passwd`. To do this, open a virtual console (press
+    `Ctrl+Alt+{F1-F6}`), then log in as `root` and set passwords:
 
     ```ShellSession
-    $ useradd -c 'Eelco Dolstra' -m eelco
-    $ passwd eelco
+    # passwd <username>
     ```
 
-    You may also want to install some software. This will be covered in
-    [](#sec-package-management).
+    Now go back to the graphical session manager, it is usually on virtual
+    console 7, press `Ctrl+Alt+F7`.
+
+    You may also want to add other users or install some software. This will be
+    covered in [](#sec-user-management) and [](#sec-package-management).
 
 ### Installation summary {#sec-installation-manual-summary}
 []{#sec-installation-summary} <!-- legacy anchor -->
