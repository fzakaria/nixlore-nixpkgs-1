From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] testers.lycheeLinkCheck: Edit documentation and messages
Date: Mon, 27 May 2024 05:55:58 +0000
Message-ID: <315017.patch.912abfa90793@nixpkgs.nixlore.dev>
In-Reply-To: <315017@nixpkgs.nixlore.dev>
References: <315017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315017/commits/912abfa907933d18ffd3ea28939f6ae7878bf158
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Valentin Gagarin <valentin.gagarin@tweag.io>
(cherry picked from commit 984b45c60921e5c46435a5dbfe3fe872cdb5066b)
---
 doc/build-helpers/testers.chapter.md  | 8 ++++----
 pkgs/build-support/testers/lychee.nix | 9 ++++++---
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index dd6989916156..80d293cf1c70 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -44,7 +44,7 @@ If the `moduleNames` argument is omitted, `hasPkgConfigModules` will use `meta.p
 
 Check a packaged static site's links with the [`lychee` package](https://search.nixos.org/packages?show=lychee&type=packages&query=lychee).
 
-You may use Nix to reproducibly build documentation sites and other static sites.
+You may use Nix to reproducibly build static websites, such as for software documentation.
 Some packages will install documentation in their `out` or `doc` outputs, or maybe you have dedicated package where you've made your static site reproducible by running a generator, such as [Hugo](https://gohugo.io/) or [mdBook](https://rust-lang.github.io/mdBook/), in a derivation.
 
 If you have a static site that can be built with Nix, you can use `lycheeLinkCheck` to check that the hyperlinks in your site are correct, and do so as part of your Nix workflow and CI.
@@ -85,11 +85,11 @@ It has two modes:
 `remap` (attribe set, optional) {#tester-lycheeLinkCheck-param-remap}
 
 : An attribute set where the attribute names are regular expressions.
-  The values should be strings, derivations or path values.
+  The values should be strings, derivations, or path values.
 
   In the returned check's default configuration, external URLs are only checked when you run the `.online` attribute.
 
-  By adding remappings, you can check offline that URLs to external resources are correct, by providing a file system based stand-in.
+  By adding remappings, you can check offline that URLs to external resources are correct, by providing a stand-in from the file system.
 
   Before checking the existence of a URL, the regular expressions are matched and replaced by their corresponding values.
 
@@ -102,7 +102,7 @@ It has two modes:
   }
   ```
 
-  Store path in the attribute values are automatically prefixed with `file://`, because lychee requires this for paths in the file system.
+  Store paths in the attribute values are automatically prefixed with `file://`, because lychee requires this for paths in the file system.
   If this is a problem, or if you need to control the order in which replacements are performed, use `extraConfig.remap` instead.
 
 `extraConfig` (attribute set) {#tester-lycheeLinkCheck-param-extraConfig}
diff --git a/pkgs/build-support/testers/lychee.nix b/pkgs/build-support/testers/lychee.nix
index f74137e17f45..80088dc4f963 100644
--- a/pkgs/build-support/testers/lychee.nix
+++ b/pkgs/build-support/testers/lychee.nix
@@ -11,9 +11,12 @@ let
     else s;
 
   withCheckedName = name:
-    throwIf
-      (hasInfix " " name)
-      "lycheeLinkCheck: remap patterns must not contain spaces. A space marks the end of the regex in lychee.toml. Please change attribute name remap.${escapeNixString name}";
+    throwIf (hasInfix " " name) ''
+      lycheeLinkCheck: remap patterns must not contain spaces.
+      A space marks the end of the regex in lychee.toml.
+
+      Please change attribute name 'remap.${escapeNixString name}'
+    '';
 
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-lycheeLinkCheck
   # or doc/builders/testers.chapter.md
