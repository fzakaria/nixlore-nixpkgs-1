From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindforger: 1.52.0 -> 2.0.0
Date: Sun, 17 Nov 2024 18:42:30 +0000
Message-ID: <314128.rc1845557787@nixpkgs.nixlore.dev>
In-Reply-To: <314128.rc1845502571@nixpkgs.nixlore.dev>
References: <314128@nixpkgs.nixlore.dev> <314128.rc1845502571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314128#discussion_r1845557787
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mindforger/default.nix b/pkgs/applications/editors/mindforger/default.nix
> @@ -1,37 +1,56 @@
> [...]
> +      cd deps/cmark-gfm/build &&
> +      cmake -DCMARK_TESTS=OFF -DCMARK_SHARED=OFF .. &&
> +      cmake --build . --parallel
> +  )'';
>  
>    doCheck = true;
>  
>    patches = [

What seems to happen is that Mindforger packages the documentation on MacOS[¹], and it's pulled to the doc folder as a git submodule[²].

[¹]: https://github.com/dvorka/mindforger/blob/de1da1d50582d3a34aa977bbd689505c3992a669/app/app.pro#L494
[²]: https://github.com/dvorka/mindforger/blob/de1da1d50582d3a34aa977bbd689505c3992a669/.gitmodules#L1

Would mind trying something like:

```diff
diff --git a/pkgs/applications/editors/mindforger/default.nix b/pkgs/applications/editors/mindforger/default.nix
index 722a425ca27b..bbda7a063c77 100644
--- a/pkgs/applications/editors/mindforger/default.nix
+++ b/pkgs/applications/editors/mindforger/default.nix
@@ -26,6 +26,12 @@ let
       rev = "4ca8688093228c599432a87d7bd945804c573d51";
       sha256 = "sha256-0WiG8aot8mc0h1BKPgC924UKQrgunZvKKBy9bD7nhoQ=";
     };
+    mindforger-repository = {
+      owner = "dvorka";
+      repo = "mindforger-repository";
+      rev = "ec81a27e5de6408bbcd3f6d7733a7c6f3b52e433";
+      sha256 = "";
+    };
   };
 in stdenv.mkDerivation {
   pname = "mindforger";
@@ -37,8 +43,13 @@ in stdenv.mkDerivation {
   buildInputs = [ curl hunspell qtbase qtwebengine ];

   # Disable the cmake hook (so we don't try to build MindForger with it), and
-  # build MindForger's internal fork of cmark-gfm ahead of MindForger itself:
-  postUnpack = "cp -TR ${srcs.cmark-gfm} $sourceRoot/deps/cmark-gfm";
+  # build MindForger's internal fork of cmark-gfm ahead of MindForger itself.
+  #
+  # Moreover unpack the docs that are needed for the MacOS build.
+  postUnpack = ''
+    cp -TR ${srcs.cmark-gfm} $sourceRoot/deps/cmark-gfm
+    cp -TR ${srcs.mindforger-repository} $sourceRoot/doc
+  '';
   dontUseCmakeConfigure = true;
   preBuild = ''(
       mkdir deps/cmark-gfm/build &&
```

On top of this PR?
