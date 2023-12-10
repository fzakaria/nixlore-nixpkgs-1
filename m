From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/4]_nixos/doc/manual:_Add_`/var/lib/nixos`_under_?= =?utf-8?q?=E2=80=9CNecessary_system_state=E2=80=9D?=
Date: Sun, 10 Dec 2023 16:48:54 +0000
Message-ID: <273384.patch.22cb8a17128b@nixpkgs.nixlore.dev>
In-Reply-To: <273384@nixpkgs.nixlore.dev>
References: <273384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273384/commits/22cb8a17128b471fca2d5aba67e8d1184abfed83
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/administration/nixos-state.section.md  | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/administration/nixos-state.section.md b/nixos/doc/manual/administration/nixos-state.section.md
index 403195faa59d..2443918c9d7c 100644
--- a/nixos/doc/manual/administration/nixos-state.section.md
+++ b/nixos/doc/manual/administration/nixos-state.section.md
@@ -6,8 +6,13 @@ can be linked from the nix store during activation.
 Moreover, `/boot` should also be persistent, as it contains the kernel, initrd,
 and the command-line determining the system environment's path in the nix store.
 
-Lastly, `users.mutableUsers` should be false, *or* the following files under
-`/etc` should all persist:
-- {manpage}`passwd(5)` and {manpage}`group(5)`,
-- {manpage}`shadow(5)` and {manpage}`gshadow(5)`,
-- {manpage}`subuid(5)` and {manpage}`subgid(5)`.
+
+## Users and groups {#sec-state-users}
+
+- `/var/lib/nixos` should persist: it holds state needed to generate stable
+  uids and gids for declaratively-managed users and groups, etc.
+- `users.mutableUsers` should be false, *or* the following files under `/etc`
+  should all persist:
+  - {manpage}`passwd(5)` and {manpage}`group(5)`,
+  - {manpage}`shadow(5)` and {manpage}`gshadow(5)`,
+  - {manpage}`subuid(5)` and {manpage}`subgid(5)`.
