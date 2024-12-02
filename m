From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwayland: propagate wayland
Date: Mon, 02 Dec 2024 17:55:46 +0000
Message-ID: <359559.c2512289502@nixpkgs.nixlore.dev>
In-Reply-To: <359559@nixpkgs.nixlore.dev>
References: <359559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359559#issuecomment-2512289502
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build sure fails without it:
```
In file included from /nix/store/ibsn29ly4v1vjkbc959yb2z9fvyrvpnx-qtbase-6.8.0/include/QtCore/qsharedpointer.h:12,
                 from /nix/store/ibsn29ly4v1vjkbc959yb2z9fvyrvpnx-qtbase-6.8.0/include/QtCore/qpointer.h:8,
                 from /nix/store/ibsn29ly4v1vjkbc959yb2z9fvyrvpnx-qtbase-6.8.0/include/QtCore/QPointer:1,
                 from /build/source/Telegram/lib_base/base/unique_qptr.h:11,
                 from /build/source/Telegram/lib_webview/webview/platform/linux/webview_linux_webkitgtk.cpp:14:
/nix/store/ibsn29ly4v1vjkbc959yb2z9fvyrvpnx-qtbase-6.8.0/include/QtCore/qsharedpointer_impl.h:932:1: note: candidate: 'template<class X, class T> QSharedPointer<typename QtSharedPointer::RemovePointer<T>::Type> qobject_cast(const QSharedPointer<T>
  932 | qobject_cast(const QSharedPointer<T> &src)
      | ^~~~~~~~~~~~
/nix/store/ibsn29ly4v1vjkbc959yb2z9fvyrvpnx-qtbase-6.8.0/include/QtCore/qsharedpointer_impl.h:932:1: note:   template argument deduction/substitution failed:
/build/source/Telegram/lib_webview/webview/platform/linux/webview_linux_webkitgtk.cpp:733:68: error: template argument 1 is invalid
  733 |                 if (const auto widget = qobject_cast<QQuickWidget*>(_widget.get())) {
      |                                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
/nix/store/ibsn29ly4v1vjkbc959yb2z9fvyrvpnx-qtbase-6.8.0/include/QtCore/qsharedpointer_impl.h:938:1: note: candidate: 'template<class X, class T> QSharedPointer<typename QtSharedPointer::RemovePointer<T>::Type> qobject_cast(const QWeakPointer<T>&>
  938 | qobject_cast(const QWeakPointer<T> &src)
      | ^~~~~~~~~~~~
/nix/store/ibsn29ly4v1vjkbc959yb2z9fvyrvpnx-qtbase-6.8.0/include/QtCore/qsharedpointer_impl.h:938:1: note:   template argument deduction/substitution failed:
/build/source/Telegram/lib_webview/webview/platform/linux/webview_linux_webkitgtk.cpp:733:68: error: template argument 1 is invalid
  733 |                 if (const auto widget = qobject_cast<QQuickWidget*>(_widget.get())) {
      |                                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
```
