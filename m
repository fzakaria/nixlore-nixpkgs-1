From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6packages.qtwayland: Update wayland.xml to version 1.23.0
Date: Thu, 29 Aug 2024 02:19:04 +0000
Message-ID: <337913.c2316586314@nixpkgs.nixlore.dev>
In-Reply-To: <337913@nixpkgs.nixlore.dev>
References: <337913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337913#issuecomment-2316586314
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But isn't the example a client?
```
The QtWayland module consists of two parts:

Wayland platform plugin:
    Enables Qt applications to be run as Wayland clients.

QtWaylandCompositor API:
    Enables the creation of Wayland compositors using Qt and QtQuick.
```
qtwayland's  example is a wayland compositor using QtWaylandCompositor API. 
Similar to wlroots,  it support drm/wayland/x11 backends, you can run it as  a client,  just like you can run sway under sway，the former is drm backend, while the latter is wayland backend

For clients side,  all GUI clients can reproduce this bug, even if it's a qt/qml client, it seems that the qtwayland's platform plugin  does not use the vendored protocol
