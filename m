From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-unwrapped: 1.9 -> 1.10
Date: Mon, 28 Oct 2024 00:19:17 +0000
Message-ID: <351752.r2397677649@nixpkgs.nixlore.dev>
In-Reply-To: <351752@nixpkgs.nixlore.dev>
References: <351752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351752#pullrequestreview-2397677649
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works for me. Tested with this overlay:
```nix
  sway-unwrapped =
    (prev.sway-unwrapped.override { wlroots = final.wlroots_0_18; }).overrideAttrs
      (
        finalAttrs: prevAttrs: {
          version = "1.10";
          src = prevAttrs.src.override {
            hash = "sha256-PzeU/niUdqI6sf2TCG19G2vNgAZJE5JCyoTwtO9uFTk=";
          };

          mesonFlags =
            let
              inherit (final.lib.strings) mesonEnable mesonOption;
              sd-bus-provider = if finalAttrs.systemdSupport then "libsystemd" else "basu";
            in
            [
              (mesonOption "sd-bus-provider" sd-bus-provider)
              (mesonEnable "tray" finalAttrs.trayEnabled)
            ];
        }
      );
```

Reviewed-by: MithicSpirit <MithicSpirit@users.noreply.github.com>
