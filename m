From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: obs-vkcapture
Date: Wed, 16 Oct 2024 16:24:06 +0000
Message-ID: <349078.c2417318729@nixpkgs.nixlore.dev>
In-Reply-To: <349078@nixpkgs.nixlore.dev>
References: <349078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349078#issuecomment-2417318729
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based upon "it's failing because it depends on the extra-cmake-modules" I tried building it in repl without those:

```
nix-repl> :b (pkgs.obs-studio-plugins.obs-vkcapture.overrideAttrs (old: { nativeBuildInputs = pkgs.lib.lists.remove pkgs.extra-cmake-modules old.nativeBuildInputs; }))
:b (pkgs.obs-studio-plugins.obs-vkcapture.overrideAttrs (old: { nativeBuildInputs = pkgs.lib.lists.remove pkgs.extra-cmake-modules old.nativeBuildInputs; }))
building '/nix/store/fjvgbymc2ps5kyqqhb1z5q13jfwcqvjg-unordered-containers-0.2.20.drv'...
```

It seems that isn't the reason for this getting pulled in though.
