From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pyside6: allow optional dependencies for darwin
Date: Mon, 29 Jul 2024 05:42:41 +0000
Message-ID: <329238.c2254989912@nixpkgs.nixlore.dev>
In-Reply-To: <329238@nixpkgs.nixlore.dev>
References: <329238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329238#issuecomment-2254989912
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > remove the optional module Designer from the darwin python bindings, since it causes linker failures.
> 
> What are these linker failures? The linker was just upgraded in master, so it’s possible the issue may have been resolved.

```pyside6> qt.shiboken: (designer) ~FileOut file /nix/store/yn6n8d8hh3id5wc5zlhy4vz2hzjn321b-pyside6-6.7.2/.build/pyside-setup-everywhere-src-6.7.2/sources/pyside6/build/PySide6/QtDesigner/PySide6/QtDesigner/qpydesignercustomwidgetcollection_wrapper.cpp not written.
pyside6> shiboken error: Could not find class "QDesignerCustomWidgetInterface" in the code model. Maybe it is forward declared?
```
Is the error on a rebased on current `master` version. It is the same I encountered. `QDesignerCustomWidgetInterface` found in `qttools`:
```
nix-locate QDesignerCustomWidgetInterface
qt6.qttools.out                                      26 r /nix/store/1gyz3xyfchyi15x98r1c6ypg4lpjnvai-qttools-6.5.3/include/QtUiPlugin/QDesignerCustomWidgetInterface
```

So it should be found, but is not.

I'm also not too sure how important `QtDesigner` is for python bindings. Also, as `qttools` was not included in `darwin` before, `QtDesigner` wasn't included anyway until I added `qttools` for `darwin`.
