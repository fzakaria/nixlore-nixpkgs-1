From: "Cybolic" <Cybolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: allow selecting qt5 or 6 and gtk3 or 4
Date: Wed, 11 Sep 2024 12:52:15 +0000
Message-ID: <292148.c2343586641@nixpkgs.nixlore.dev>
In-Reply-To: <292148@nixpkgs.nixlore.dev>
References: <292148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292148#issuecomment-2343586641
X-GitHub-Login: Cybolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I could get Vivaldi to run with adding `libsForQt5.qt5.qtwayland` and running it with `--ozone-platform=wayland` as well as this mentioned setup:

> I confirm that for Plasma 6 the following does the trick :
> 
> ```nix
> cus_vivaldi = pkgs.vivaldi.overrideAttrs (oldAttrs: {
>       dontWrapQtApps = false;
>       dontPatchELF = true;
>       nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ pkgs.kdePackages.wrapQtAppsHook ];
>     });
> ```

\- both of those setups produced a mix of blank Vivaldi windows and/or blank/non-rendering tabs.

What finally worked for me, was using the same change as is in this PR, which still works on the current version in nixpkgs unstable:

```nix
(pkgs.vivaldi.overrideAttrs (oldAttrs: {
  buildPhase = builtins.replaceStrings
    ["for f in libGLESv2.so libqt5_shim.so ; do"]
    ["for f in libGLESv2.so libqt5_shim.so libqt6_shim.so ; do"]
    oldAttrs.buildPhase
  ;
})).override {
  qt5 = pkgs.qt6;
  commandLineArgs = [ "--ozone-platform=wayland" ];
  # The following two are just my preference, feel free to leave them out
  proprietaryCodecs = true;
  enableWidevine = true;
};
```

I'm running Plasma 6 on Wayland, so that might have something to do with my issues with qt5.
