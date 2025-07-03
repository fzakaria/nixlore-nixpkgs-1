From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fixup! editions
Date: Thu, 03 Jul 2025 15:38:26 +0000
Message-ID: <422127.patch.588706cb04ee@nixpkgs.nixlore.dev>
In-Reply-To: <422127@nixpkgs.nixlore.dev>
References: <422127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422127/commits/588706cb04ee4c95aa0c635a2f6a23eb566616e0
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copyparty/package.nix | 63 ++++++++++++++++++++++++++-
 1 file changed, 62 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/copyparty/package.nix b/pkgs/by-name/co/copyparty/package.nix
index c8ba8a73fb4b..240117bd45f6 100644
--- a/pkgs/by-name/co/copyparty/package.nix
+++ b/pkgs/by-name/co/copyparty/package.nix
@@ -35,6 +35,65 @@ let
 
 */
 
+/*
+im:
+RUN     apk --no-cache add !pyc \
+            tzdata wget mimalloc2 mimalloc2-insecure \
+            py3-jinja2 py3-argon2-cffi py3-pillow py3-mutagen
+*/
+
+/*
+ac:
+RUN     apk --no-cache add !pyc \
+            tzdata wget mimalloc2 mimalloc2-insecure \
+            py3-jinja2 py3-argon2-cffi py3-pyzmq py3-pillow \
+            ffmpeg
+*/
+
+/*
+iv:
+RUN     apk add -U !pyc \
+            tzdata wget mimalloc2 mimalloc2-insecure \
+            py3-jinja2 py3-argon2-cffi py3-pyzmq py3-pillow \
+            py3-pip py3-cffi \
+            ffmpeg \
+            py3-magic \
+            vips-jxl vips-heif vips-poppler vips-magick \
+        && apk add -t .bd \
+            bash wget gcc g++ make cmake patchelf \
+            python3-dev py3-wheel libffi-dev \
+        && rm -f /usr/lib/python3* /EXTERNALLY-MANAGED \
+        && python3 -m pip install pyvips \
+        && apk del py3-pip .bd
+*/
+
+/*
+dj:
+COPY    i/bin/mtag/install-deps.sh ./
+COPY    i/bin/mtag/audio-bpm.py /mtag/
+COPY    i/bin/mtag/audio-key.py /mtag/
+RUN     apk add -U !pyc \
+            tzdata wget mimalloc2 mimalloc2-insecure \
+            py3-jinja2 py3-argon2-cffi py3-pyzmq py3-pillow \
+            py3-pip py3-cffi \
+            ffmpeg \
+            py3-magic \
+            vips-jxl vips-heif vips-poppler vips-magick \
+            py3-numpy fftw libsndfile \
+            vamp-sdk vamp-sdk-libs \
+        && apk add -t .bd \
+            bash wget gcc g++ make cmake patchelf \
+            python3-dev ffmpeg-dev fftw-dev libsndfile-dev \
+            py3-wheel py3-numpy-dev libffi-dev \
+            vamp-sdk-dev \
+        && rm -f /usr/lib/python3* /EXTERNALLY-MANAGED \
+        && python3 -m pip install pyvips \
+        && bash install-deps.sh \
+        && apk del py3-pip .bd \
+        && chmod 777 /root \
+        && ln -s /root/vamp /root/.local /
+*/
+
 in
 
 python3Packages.buildPythonApplication rec {
@@ -53,7 +112,9 @@ python3Packages.buildPythonApplication rec {
 
   dependencies = with python3Packages; ([
     jinja2
-  ] ++ (optionalsEd "ac" [
+  ] ++ (optionalsEd "im" [
+    mutagen
+  ]) ++ (optionalsEd "ac" [
     argon2-cffi
     pyzmq
     pillow
