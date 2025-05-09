From: =?utf-8?q?Alejandro_S=C3=A1nchez_Medina?= <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs: add overview information for redirects checks
Date: Fri, 09 May 2025 16:51:55 +0000
Message-ID: <405649.patch.fbcd74372cee@nixpkgs.nixlore.dev>
In-Reply-To: <405649@nixpkgs.nixlore.dev>
References: <405649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405649/commits/fbcd74372cee833834551fb9486f18564670eed7
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md                                      | 14 +++++++++++++-
 .../manual/contributing-to-this-manual.chapter.md  |  4 +---
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/doc/README.md b/doc/README.md
index 531c38acdfa5..aad44b5c9842 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -42,7 +42,19 @@ It is a daemon, that:
 2. HTTP serves the manual, injecting a script that triggers reload on changes
 3. opens the manual in the default browser
 
-### Testing redirects
+### Redirects check
+
+In order to improve the reading experience of the manuals, since [PR 353513](https://github.com/NixOS/nixpkgs/pull/353513), documentation anchors are checked in CI so that they always redirect to a relevant section instead of failing. For example, if support for a package is dropped, resulting in its deletion from the package set, the anchor leading to its documentation should redirect to the release notes section where this case is explained.
+
+The checks are done directly by `nixos-render-docs`, by comparing with a collection of identifiers in `redirects.json` files. More information is provided in `nrd`'s [README](../pkgs/by-name/ni/nixos-render-docs/README.md).
+
+#### Managing identifiers inside redirects.json files
+
+In order to manipulate the `redirects.json`, the `redirects` utility is accessible from the shell provided in the source directory.
+
+While more documentation is provided, you can read its [source code](../pkgs/by-name/ni/nixos-render-docs-redirects/src).
+
+#### Manually testing redirects
 
 Once you have a successful build, you can open the relevant HTML (path mentioned above) in a browser along with the anchor, and observe the redirection.
 
diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
index 7515bef44b10..78beb9f856d6 100644
--- a/nixos/doc/manual/contributing-to-this-manual.chapter.md
+++ b/nixos/doc/manual/contributing-to-this-manual.chapter.md
@@ -19,9 +19,7 @@ The above instructions don't deal with the appendix of available `configuration.
 
 ## Testing redirects {#sec-contributing-redirects}
 
-Once you have a successful build, you can open the relevant HTML (path mentioned above) in a browser along with the anchor, and observe the redirection.
-
-Note that if you already loaded the page and *then* input the anchor, you will need to perform a reload. This is because browsers do not re-run client JS code when only the anchor has changed.
+Check further context and instructions in the [Nixpkgs manual docs README](../../../doc/README.md#redirects-check).
 
 ## Contributing to the `configuration.nix` options documentation {#sec-contributing-options}
 
