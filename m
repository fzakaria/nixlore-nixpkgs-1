From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] doc/as-a-function: Edit
Date: Mon, 30 Sep 2024 08:39:19 +0000
Message-ID: <345459.patch.eaa3ff4461fb@nixpkgs.nixlore.dev>
In-Reply-To: <345459@nixpkgs.nixlore.dev>
References: <345459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345459/commits/eaa3ff4461fbd545c0698d235f37697a34055d0c
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/using/as-a-function.chapter.md | 7 +++++--
 pkgs/top-level/default.nix         | 7 ++++---
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/doc/using/as-a-function.chapter.md b/doc/using/as-a-function.chapter.md
index b28d08009d02..97a709edd761 100644
--- a/doc/using/as-a-function.chapter.md
+++ b/doc/using/as-a-function.chapter.md
@@ -98,12 +98,15 @@ in pkgs.hello
 These parameters existed before [`hostPlatform` and `buildPlatform`](#sec-nixpkgs-arguments-platforms) were introduced.
 They are still supported, but are not recommended for new code.
 
-The main difference is that these parameters default to [`builtins.currentSystem`], which is not recommended for pure code.
+The main difference is that these parameters default to [`builtins.currentSystem`], which does not work for pure code.
 
 Furthermore, their design is optimized for impure command line use.
 
-Unlike `hostPlatform`, `crossSystem` is not always set, so it does not make for a nice abstraction of compilation.
+The term "local" is misleading, because it need not match the platform where the Nix command is run.
 
+The term "cross" is also misleading because its value may equal `localSystem`.
+
+Finally `crossSystem` may have to be unset as an input, complicating some code that calls the Nixpkgs function.
 <!-- This example transgresses the guidelines a bit, but we have an audience here that needs answers, because who likes change. Without explanation, this comes across as a superficial, unnecessary and annoying change. Remove this example in 2026 when it is irrelevant. -->
 For example, [`nixos-generate-config`] wasn't initially able to set the platform in `hardware-configuration.nix` without making assumptions about cross versus native compilation, resulting in a need for you to manually specify `system` when Flakes were introduced.
 
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index ceb0ac603a40..417cae9bab11 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -17,7 +17,8 @@
    or dot-files. */
 
 let
-  # This is not pkgs/top-level/impure.nix or default.nix, so we'll need at least something.
+  # This file has pure behavior, unlike pkgs/top-level/impure.nix or default.nix,
+  # so we can't infer everything from the expression language environment.
   noArgumentError =
     abort ''
       You must specify the hostPlatform argument to nixpkgs, to specify the platform on which the packages will run.
@@ -27,11 +28,11 @@ let
 in
 {
   # Where the packages will run
-  # TODO: document in the manual
+  # See doc/using/as-a-function.chapter.md
   hostPlatform ? noArgumentError,
 
   # Where the derivations are built. Default: hostPlatform.
-  # TODO: document in the manual
+  # See doc/using/as-a-function.chapter.md
   buildPlatform ? hostPlatform,
 
   # (legacy) The system packages will be built on. See the manual for the
