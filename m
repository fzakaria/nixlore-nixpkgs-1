From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] curl: fix SIGPIPE regression in 8.9.1
Date: Wed, 31 Jul 2024 12:09:20 +0000
Message-ID: <331275.patch.8a8cb585aa54@nixpkgs.nixlore.dev>
In-Reply-To: <331275@nixpkgs.nixlore.dev>
References: <331275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331275/commits/8a8cb585aa54f4fd0e24e86165322beacb3fcb43
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(lib)curl 8.9.1 introduces a bug which causes various programs to crash [0] [1].
curl's developers have no plans to make a new patch release at this time [2].

[0]: https://github.com/curl/curl/issues/14344
[1]: https://github.com/transmission/transmission/issues/7035
[2]: https://github.com/curl/curl/issues/14344#issuecomment-2269497552
---
 pkgs/tools/networking/curl/default.nix        |  6 ++++
 .../networking/curl/fix-sigpipe-leak.patch    | 32 +++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/tools/networking/curl/fix-sigpipe-leak.patch

diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index afa05aeb84be..71fd5e93c02f 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -59,6 +59,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8pL2zAUdW7q/cl74XUMt/qzIcR3XF+qXYSrlkGQ4AeU=";
   };
 
+  patches = [
+    # fixes https://github.com/curl/curl/issues/14344
+    # https://github.com/curl/curl/pull/14390
+    ./fix-sigpipe-leak.patch
+  ];
+
   # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
   # necessary for FreeBSD code path in configure
   postPatch = ''
diff --git a/pkgs/tools/networking/curl/fix-sigpipe-leak.patch b/pkgs/tools/networking/curl/fix-sigpipe-leak.patch
new file mode 100644
index 000000000000..f4f0346d8815
--- /dev/null
+++ b/pkgs/tools/networking/curl/fix-sigpipe-leak.patch
@@ -0,0 +1,32 @@
+From 3eec5afbd0b6377eca893c392569b2faf094d970 Mon Sep 17 00:00:00 2001
+From: Daniel Stenberg <daniel@haxx.se>
+Date: Mon, 5 Aug 2024 00:17:17 +0200
+Subject: [PATCH] sigpipe: init the struct so that first apply ignores
+
+Initializes 'no_signal' to TRUE, so that a call to sigpipe_apply() after
+init ignores the signal (unless CURLOPT_NOSIGNAL) is set.
+
+I have read the existing code multiple times now and I think it gets the
+initial state reversed this missing to ignore.
+
+Regression from 17e6f06ea37136c36d27
+
+Reported-by: Rasmus Thomsen
+Fixes #14344
+Closes #14390
+---
+ lib/sigpipe.h | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/lib/sigpipe.h b/lib/sigpipe.h
+index b91a2f51333956..d78afd905d3414 100644
+--- a/lib/sigpipe.h
++++ b/lib/sigpipe.h
+@@ -39,6 +39,7 @@ struct sigpipe_ignore {
+ static void sigpipe_init(struct sigpipe_ignore *ig)
+ {
+   memset(ig, 0, sizeof(*ig));
++  ig->no_signal = TRUE;
+ }
+ 
+ /*
