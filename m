From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: does not work in 25.05 in plasma6 with a disabled KDE Wallet
Date: Tue, 20 May 2025 17:47:43 +0000
Message-ID: <409134.c2895325758@nixpkgs.nixlore.dev>
In-Reply-To: <409134@nixpkgs.nixlore.dev>
References: <409134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409134#issuecomment-2895325758
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround from the last link also works here:

```nix
    (pkgs.vivaldi.overrideAttrs (oldAttrs: {
      dontWrapQtApps = false;
      dontPatchELF = true;
      nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ pkgs.kdePackages.wrapQtAppsHook ];
    })).override
      {
        commandLineArgs = ''
          --password-store=basic
        '';
      };

```

This removes the issue with the disabled kde wallet. Not sure, if there is anything else that can be done from the nixos side.
Mainly created the post, so that someone else with the same issue get's a possible solution.
