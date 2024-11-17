From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindforger: 1.52.0 -> 2.0.0
Date: Sun, 17 Nov 2024 16:00:02 +0000
Message-ID: <314128.rc1845502571@nixpkgs.nixlore.dev>
In-Reply-To: <314128.patch.2746d34fb735@nixpkgs.nixlore.dev>
References: <314128@nixpkgs.nixlore.dev> <314128.patch.2746d34fb735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314128#discussion_r1845502571
X-GitHub-Login: FliegendeWurst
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

Please set meta.platforms = linux or fix
```
       > ranlib -s libmindforger.a
       > ranlib: file: libmindforger.a(link.o) has no symbols
       > ranlib: file: libmindforger.a(naive_autolinking_preprocessor.o) has no symbols
       > make[1]: Leaving directory '/private/tmp/nix-build-mindforger-2.0.0.drv-0/source/lib'
       > cd app/ && ( test -e Makefile || /nix/store/n84f7j30ni38zl56rfih32nc6yp30qcd-qtbase-5.15.12-dev/bin/qmake -o Makefile /private/tmp/nix-build-mindforger-2.0.0.drv-0/source/app/app.pro PREFIX=/nix/store/ma3qya28jjrwpbq04pasw9yl1pw9p2j1-mindforger-2.0.0 NIX_OUTPUT_OUT=/nix/store/ma3qya28jjrwpbq04pasw9yl1pw9p2j1-mindforger-2.0.0 NIX_OUTPUT_DEV=/nix/store/ma3qya28jjrwpbq04pasw9yl1pw9p2j1-mindforger-2.0.0 NIX_OUTPUT_BIN=/nix/store/ma3qya28jjrwpbq04pasw9yl1pw9p2j1-mindforger-2.0.0 NIX_OUTPUT_DOC=/nix/store/ma3qya28jjrwpbq04pasw9yl1pw9p2j1-mindforger-2.0.0/share/doc/qt-5.15.12 NIX_OUTPUT_QML=/nix/store/ma3qya28jjrwpbq04pasw9yl1pw9p2j1-mindforger-2.0.0/lib/qt-5.15.12/qml NIX_OUTPUT_PLUGIN=/nix/store/ma3qya28jjrwpbq04pasw9yl1pw9p2j1-mindforger-2.0.0/lib/qt-5.15.12/plugins CONFIG+=release CONFIG+=nostrip CONFIG+=mfnoccache CONFIG+=mfwebengine ) && make -f Makefile
       > make[1]: Entering directory '/private/tmp/nix-build-mindforger-2.0.0.drv-0/source/app'
       > make[1]: *** No rule to make target '../doc/limbo', needed by 'mindforger.app/Contents/Resources/mindforger-repository/limbo'.  Stop.
       > make[1]: Leaving directory '/private/tmp/nix-build-mindforger-2.0.0.drv-0/source/app'
       > make: *** [Makefile:76: sub-app-make_first] Error 2
```
