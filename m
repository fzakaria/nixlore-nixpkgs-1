From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roc-toolkit: 0.3.0 -> 0.4.0
Date: Mon, 24 Jun 2024 08:54:54 +0000
Message-ID: <320870.c2185964928@nixpkgs.nixlore.dev>
In-Reply-To: <320870@nixpkgs.nixlore.dev>
References: <320870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320870#issuecomment-2185964928
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but it's a big rebuild so maybe I can tell you if it works in the morning.

I have just discovered that I can use `system.replaceRuntimeDependencies` to test patches without rebuilding half the world, and can confirm that the patch fixes the issue for me.

Tested with:

```nix
  system.replaceRuntimeDependencies = [
    {
      original = pkgs.pipewire;
      replacement = pkgs.pipewire.overrideAttrs (old: {
        patches = (old.patches or []) ++ [
          (pkgs.fetchpatch {
            url = "https://gitlab.freedesktop.org/pipewire/pipewire/-/merge_requests/2048.patch";
            hash = "sha256-UQTWnw2fJ8Sx+eMaUmbJEFopV3HPr63v4xVtk0z3/xM=";
          })
        ];
      });
    }
  ];
```
