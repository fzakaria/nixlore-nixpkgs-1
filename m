From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alpaca: 6.1.7 -> 7.7.5
Date: Sat, 28 Jun 2025 06:01:02 +0000
Message-ID: <420698.patch.173f1a6132ba@nixpkgs.nixlore.dev>
In-Reply-To: <420698@nixpkgs.nixlore.dev>
References: <420698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420698/commits/173f1a6132ba21143f089ae3db8b65c8d0461eec
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alpaca/package.nix | 52 +++++++++++++++++++++---------
 1 file changed, 36 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
index 09f48fdf86a9..01644c46b5b3 100644
--- a/pkgs/by-name/al/alpaca/package.nix
+++ b/pkgs/by-name/al/alpaca/package.nix
@@ -15,19 +15,23 @@
   ollama,
   vte-gtk4,
   libspelling,
+  gst_all_1,
+  pipewire,
+  libportal,
+
   nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "alpaca";
-  version = "6.1.7";
+  version = "7.7.5";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "Jeffser";
     repo = "Alpaca";
     tag = version;
-    hash = "sha256-9UXaJpkz9F2D490bMKU/xv+rgfrxstm1DuDwpMmydI0=";
+    hash = "sha256-GA6gBMltS37HBjAe5a6BxJnH592fn6Srf1gY7AdJvuo=";
   };
 
   nativeBuildInputs = [
@@ -45,24 +49,40 @@ python3Packages.buildPythonApplication rec {
     gtksourceview5
     vte-gtk4
     libspelling
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    pipewire
+    libportal
   ];
 
-  dependencies = with python3Packages; [
-    pygobject3
-    requests
-    pillow
-    html2text
-    youtube-transcript-api
-    pydbus
-    odfpy
-    pyicu
-    matplotlib
-    openai
-    markitdown
-  ];
+  dependencies =
+    with python3Packages;
+    [
+      pygobject3
+      requests
+      pillow
+      html2text
+      youtube-transcript-api
+      pydbus
+      odfpy
+      pyicu
+      matplotlib
+      openai
+      markitdown
+      opencv4
+      duckduckgo-search
+      rembg
+    ]
+    ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   optional-dependencies = {
-    speech-to-text = [ python3Packages.openai-whisper ];
+    speech-to-text = [
+      python3Packages.kokoro
+      python3Packages.openai-whisper
+      python3Packages.pyaudio
+      python3Packages.sounddevice
+      python3Packages.spacy-models.en_core_web_sm
+    ];
   };
 
   dontWrapGApps = true;
