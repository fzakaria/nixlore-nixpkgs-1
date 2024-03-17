From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw: 3.3.10 -> 3.4
Date: Sun, 17 Mar 2024 18:42:33 +0000
Message-ID: <293296.c2002574423@nixpkgs.nixlore.dev>
In-Reply-To: <293296@nixpkgs.nixlore.dev>
References: <293296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293296#issuecomment-2002574423
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also to add, when I add the PR glfw like this to PrismLauncher:
```
    glfw = inputs.nixpkgs-glfw.legacyPackages.${prev.system}.glfw.override {
      waylandSupport = true;
    };

    prismlauncher-qt5 = prev.prismlauncher-qt5.override {
      glfw = inputs.nixpkgs-glfw.legacyPackages.${prev.system}.glfw;
    };\
```
I can actually get the game to run through XWayland but it still flickers. However, the flickering isn't as intense or frequent as it was when I just use either the library glfw or the current nixpkg glfw. But the flickering does get worse when I enable shaders, becomes as bad as it is with the nixpkg version/library version
