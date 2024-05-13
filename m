From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openrazer-daemon broke after system update
Date: Mon, 13 May 2024 07:08:49 +0000
Message-ID: <310205.c2106811635@nixpkgs.nixlore.dev>
In-Reply-To: <310205@nixpkgs.nixlore.dev>
References: <310205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310205#issuecomment-2106811635
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

      
```nix
 #openrazer fix
        openrazer-daemon = super.openrazer-daemon.overrideAttrs (oldAttrs: {
          nativeBuildInputs = (oldAttrs.nativeBuildInputs or []) ++ [pkgs.gobject-introspection pkgs.wrapGAppsHook3 pkgs.python3Packages.wrapPython];
        });
``` 
overlay fix for anyone who have this issue.
