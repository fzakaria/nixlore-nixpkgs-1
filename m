From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpwgraph: enable Wayland
Date: Tue, 31 Oct 2023 18:06:49 +0000
Message-ID: <264604.c1787727808@nixpkgs.nixlore.dev>
In-Reply-To: <264604@nixpkgs.nixlore.dev>
References: <264604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264604#issuecomment-1787727808
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. Seems to work. Could you add a comment that `qtwayland` would be a runtime dependency once we move this to Qt 6?

No need, that's always the case. Actually I can create PR for moving to Qt6 after this one, here is an overlay for testing:

```nix
qpwgraph = final: prev: (prev.qpwgraph.override {
  inherit (final.stdenv) mkDerivation;
}).overrideAttrs (old: {
  buildInputs = with final; [
    qt6.qtbase
    qt6.qtsvg
    qt6.qtwayland
    qt6.wrapQtAppsHook
  ] ++ old.buildInputs;
  cmakeFlags = [ "-DCONFIG_WAYLAND=ON" ];
});
```
Although it seems there are still some issues with `QT_QPA_PLATFORMTHEME=gtk3` theming.

(if you can submit a PR yourself it would be gladly appreciated, I'm pretty lazy)
