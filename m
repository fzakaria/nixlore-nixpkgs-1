From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.ws-butler: 20250310 -> 20250613
Date: Mon, 23 Jun 2025 05:12:49 +0000
Message-ID: <419163.patch.e148723aa7ad@nixpkgs.nixlore.dev>
In-Reply-To: <419163@nixpkgs.nixlore.dev>
References: <419163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419163/commits/e148723aa7adfd238be88fca15c7ee741966ad89
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous version wasn't building:

```
   > exporting https://git.savannah.gnu.org/git/emacs/nongnu.git (rev 9ee5a7657a22e836618813c2e2b64a548d27d2ff) into /nix/store/4cmfwrxnib7bpil5maqm6yk5hr6f6iqg-nongnu-9ee5a76
       > Initialized empty Git repository in /nix/store/4cmfwrxnib7bpil5maqm6yk5hr6f6iqg-nongnu-9ee5a76/.git/
       > error: Server does not allow request for unadvertised object 9ee5a7657a22e836618813c2e2b64a548d27d2ff
       > remote: Counting objects: 547554, done.
       > remote: Compressing objects: 100% (184964/184964), done.
       > remote: Total 547554 (delta 357515), reused 544360 (delta 355128)
       > Receiving objects: 100% (547554/547554), 403.21 MiB | 3.76 MiB/s, done.
       > Resolving deltas: 100% (357515/357515), done.
       > error: Could not read 2a59ce05bd0a86db1911f07adb942f10b8540614
       > fatal: Failed to traverse parents of commit b1c16e50e93c662a12c49ac8f18b607656238361
       > error: https://git.savannah.gnu.org/git/emacs/nongnu.git did not send all necessary objects
       > Unable to checkout 9ee5a7657a22e836618813c2e2b64a548d27d2ff from https://git.savannah.gnu.org/git/emacs/nongnu.git.
       For full logs, run:
         nix log /nix/store/4qzv3px4g34i56dn6p359gc84fjgm4r7-nongnu-9ee5a76.drv
error: 1 dependencies of derivation '/nix/store/gm6rrfc1v3bqsixxp4g65dfrwr2sa2br-emacs-ws-butler-20250310.205.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4pfyh2ikp8f76wg8f793fhjqvfz3dr29-emacs-unstable-with-packages-30.1.90.drv' failed to build
```
---
 .../editors/emacs/elisp-packages/recipes-archive-melpa.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index cdeb47ca8681..60a9a86cb91b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -133262,11 +133262,11 @@
   "url": "https://git.savannah.gnu.org/git/emacs/nongnu.git",
   "unstable": {
    "version": [
-    20250310,
+    20250613,
     205
    ],
-   "commit": "9ee5a7657a22e836618813c2e2b64a548d27d2ff",
-   "sha256": "0ivpgib2bxv7x6cp04mj8crc1a60d7c77jcc59sj14scq4jqbmjb"
+   "commit": "67c49cfdf5a5a9f28792c500c8eb0017cfe74a3a",
+   "sha256": "sha256-maOhnDkG3GibrbI1EuPRY+Ej4AZJgbFheu6lC72vZ4w="
   },
   "stable": {
    "version": [
