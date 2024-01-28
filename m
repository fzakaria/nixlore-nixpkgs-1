From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.mozc: 2.26.4660.102 -> 2.29.5268.102
Date: Sun, 28 Jan 2024 17:25:02 +0000
Message-ID: <282148.c1913667258@nixpkgs.nixlore.dev>
In-Reply-To: <282148@nixpkgs.nixlore.dev>
References: <282148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282148#issuecomment-1913667258
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy
> I've tried nix-build -A ibus-engines.mozc.deps --check several times and hash is stable for now, it would be good if we had a copy of old deps derivation so that we could see what changed

I found an older copy I had around and checked the difference. It seems like the dependencies have the hash of some packages, wich means that the hash will change if there's any update to the dep inputs.

  Diff from an older version
```diff
diff --git a/a/external/ibus/BUILD.bazel b/b/external/ibus/BUILD.bazel
index 17b5104..5b22f98 100755
--- a/a/external/ibus/BUILD.bazel
+++ b/b/external/ibus/BUILD.bazel
@@ -6,19 +6,19 @@ package(
 cc_library(
     name = "ibus",
     hdrs = glob([
-        "nix/store/hvpil7yyqfiv87rgzvzjrq41daa182my-ibus-1.5.28-dev/include/ibus-1.0/**",
-        "nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3/lib/glib-2.0/include/**",
-        "nix/store/vdaqdd9l32mnpxlv645y4sjslm82yv9x-glib-2.78.3-dev/include/**",
-        "nix/store/vdaqdd9l32mnpxlv645y4sjslm82yv9x-glib-2.78.3-dev/include/glib-2.0/**"
+        "nix/store/06bn3nr5b1fhz70sdrvr2ccyndpdriib-glib-2.78.3-dev/include/**",
+        "nix/store/06bn3nr5b1fhz70sdrvr2ccyndpdriib-glib-2.78.3-dev/include/glib-2.0/**",
+        "nix/store/1s7z43yp594lrz7ymhvyj1b9g8b8mg0y-ibus-1.5.28-dev/include/ibus-1.0/**",
+        "nix/store/kl4j6fjadg3lqaqv8r9p1lsjrwmi4cz8-glib-2.78.3/lib/glib-2.0/include/**"
     ]),
     copts = [
         ""
     ],
     includes = [
-        "nix/store/hvpil7yyqfiv87rgzvzjrq41daa182my-ibus-1.5.28-dev/include/ibus-1.0",
-        "nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3/lib/glib-2.0/include",
-        "nix/store/vdaqdd9l32mnpxlv645y4sjslm82yv9x-glib-2.78.3-dev/include",
-        "nix/store/vdaqdd9l32mnpxlv645y4sjslm82yv9x-glib-2.78.3-dev/include/glib-2.0"
+        "nix/store/06bn3nr5b1fhz70sdrvr2ccyndpdriib-glib-2.78.3-dev/include",
+        "nix/store/06bn3nr5b1fhz70sdrvr2ccyndpdriib-glib-2.78.3-dev/include/glib-2.0",
+        "nix/store/1s7z43yp594lrz7ymhvyj1b9g8b8mg0y-ibus-1.5.28-dev/include/ibus-1.0",
+        "nix/store/kl4j6fjadg3lqaqv8r9p1lsjrwmi4cz8-glib-2.78.3/lib/glib-2.0/include"
     ],
     linkopts = [
         "-lgio-2.0",
diff --git a/b/external/ibus/nix/store/06bn3nr5b1fhz70sdrvr2ccyndpdriib-glib-2.78.3-dev/include b/b/external/ibus/nix/store/06bn3nr5b1fhz70sdrvr2ccyndpdriib-glib-2.78.3-dev/include
new file mode 120000
index 0000000..980767b
--- /dev/null
+++ b/b/external/ibus/nix/store/06bn3nr5b1fhz70sdrvr2ccyndpdriib-glib-2.78.3-dev/include
@@ -0,0 +1 @@
+/nix/store/06bn3nr5b1fhz70sdrvr2ccyndpdriib-glib-2.78.3-dev/include
\ No newline at end of file
diff --git a/b/external/ibus/nix/store/1s7z43yp594lrz7ymhvyj1b9g8b8mg0y-ibus-1.5.28-dev/include/ibus-1.0 b/b/external/ibus/nix/store/1s7z43yp594lrz7ymhvyj1b9g8b8mg0y-ibus-1.5.28-dev/include/ibus-1.0
new file mode 120000
index 0000000..add8bc8
--- /dev/null
+++ b/b/external/ibus/nix/store/1s7z43yp594lrz7ymhvyj1b9g8b8mg0y-ibus-1.5.28-dev/include/ibus-1.0
@@ -0,0 +1 @@
+/nix/store/1s7z43yp594lrz7ymhvyj1b9g8b8mg0y-ibus-1.5.28-dev/include/ibus-1.0
\ No newline at end of file
diff --git a/a/external/ibus/nix/store/hvpil7yyqfiv87rgzvzjrq41daa182my-ibus-1.5.28-dev/include/ibus-1.0 b/a/external/ibus/nix/store/hvpil7yyqfiv87rgzvzjrq41daa182my-ibus-1.5.28-dev/include/ibus-1.0
deleted file mode 120000
index 54e99ab..0000000
--- a/a/external/ibus/nix/store/hvpil7yyqfiv87rgzvzjrq41daa182my-ibus-1.5.28-dev/include/ibus-1.0
+++ /dev/null
@@ -1 +0,0 @@
-/nix/store/hvpil7yyqfiv87rgzvzjrq41daa182my-ibus-1.5.28-dev/include/ibus-1.0
\ No newline at end of file
diff --git a/b/external/ibus/nix/store/kl4j6fjadg3lqaqv8r9p1lsjrwmi4cz8-glib-2.78.3/lib/glib-2.0/include b/b/external/ibus/nix/store/kl4j6fjadg3lqaqv8r9p1lsjrwmi4cz8-glib-2.78.3/lib/glib-2.0/include
new file mode 120000
index 0000000..d40e5f5
--- /dev/null
+++ b/b/external/ibus/nix/store/kl4j6fjadg3lqaqv8r9p1lsjrwmi4cz8-glib-2.78.3/lib/glib-2.0/include
@@ -0,0 +1 @@
+/nix/store/kl4j6fjadg3lqaqv8r9p1lsjrwmi4cz8-glib-2.78.3/lib/glib-2.0/include
\ No newline at end of file
diff --git a/a/external/ibus/nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3/lib/glib-2.0/include b/a/external/ibus/nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3/lib/glib-2.0/include
deleted file mode 120000
index 98c4e9f..0000000
--- a/a/external/ibus/nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3/lib/glib-2.0/include
+++ /dev/null
@@ -1 +0,0 @@
-/nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3/lib/glib-2.0/include
\ No newline at end of file
diff --git a/a/external/ibus/nix/store/vdaqdd9l32mnpxlv645y4sjslm82yv9x-glib-2.78.3-dev/include b/a/external/ibus/nix/store/vdaqdd9l32mnpxlv645y4sjslm82yv9x-glib-2.78.3-dev/include
deleted file mode 120000
index e3a34a7..0000000
--- a/a/external/ibus/nix/store/vdaqdd9l32mnpxlv645y4sjslm82yv9x-glib-2.78.3-dev/include
+++ /dev/null
@@ -1 +0,0 @@
-/nix/store/vdaqdd9l32mnpxlv645y4sjslm82yv9x-glib-2.78.3-dev/include
\ No newline at end of file
diff --git a/a/external/qt_linux/BUILD.bazel b/b/external/qt_linux/BUILD.bazel
index 8c28eb8..2a29adf 100755
--- a/a/external/qt_linux/BUILD.bazel
+++ b/b/external/qt_linux/BUILD.bazel
@@ -6,11 +6,11 @@ package(
 cc_library(
     name = "qt_linux",
     hdrs = glob([
-        "nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/include/**",
-        "nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/include/QtCore/**",
-        "nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/include/QtGui/**",
-        "nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/include/QtWidgets/**",
-        "nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/mkspecs/linux-g++/**"
+        "nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/include/**",
+        "nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/include/QtCore/**",
+        "nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/include/QtGui/**",
+        "nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/include/QtWidgets/**",
+        "nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/mkspecs/linux-g++/**"
     ]),
     copts = [
         "-DQT_CORE_LIB",
@@ -18,11 +18,11 @@ cc_library(
         "-DQT_WIDGETS_LIB"
     ],
     includes = [
-        "nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/include",
-        "nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/include/QtCore",
-        "nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/include/QtGui",
-        "nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/include/QtWidgets",
-        "nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/mkspecs/linux-g++"
+        "nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/include",
+        "nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/include/QtCore",
+        "nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/include/QtGui",
+        "nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/include/QtWidgets",
+        "nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/mkspecs/linux-g++"
     ],
     linkopts = [
         "-lQt6Core",
diff --git a/a/external/qt_linux/libexec b/b/external/qt_linux/libexec
index 933c534..ae3cd8b 120000
--- a/a/external/qt_linux/libexec
+++ b/b/external/qt_linux/libexec
@@ -1 +1 @@
-/nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/libexec
\ No newline at end of file
+/nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/libexec
\ No newline at end of file
diff --git a/b/external/qt_linux/nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/include b/b/external/qt_linux/nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/include
new file mode 120000
index 0000000..5659261
--- /dev/null
+++ b/b/external/qt_linux/nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/include
@@ -0,0 +1 @@
+/nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/include
\ No newline at end of file
diff --git a/b/external/qt_linux/nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/mkspecs/linux-g++ b/b/external/qt_linux/nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/mkspecs/linux-g++
new file mode 120000
index 0000000..655dba7
--- /dev/null
+++ b/b/external/qt_linux/nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/mkspecs/linux-g++
@@ -0,0 +1 @@
+/nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/mkspecs/linux-g++
\ No newline at end of file
diff --git a/a/external/qt_linux/nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/include b/a/external/qt_linux/nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/include
deleted file mode 120000
index 2a84ecc..0000000
--- a/a/external/qt_linux/nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/include
+++ /dev/null
@@ -1 +0,0 @@
-/nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/include
\ No newline at end of file
diff --git a/a/external/qt_linux/nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/mkspecs/linux-g++ b/a/external/qt_linux/nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/mkspecs/linux-g++
deleted file mode 120000
index 764d447..0000000
--- a/a/external/qt_linux/nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/mkspecs/linux-g++
+++ /dev/null
@@ -1 +0,0 @@
-/nix/store/r3d3wnmh480g9zy5pwj1s8qwljv3ppqk-qtbase-6.6.1/mkspecs/linux-g++
\ No newline at end of file
```
To me this seems like a bug in `buildBazelPackage`. I will see if there's any easy way I can fix this, but we may have to wait for the merge of this PR.
