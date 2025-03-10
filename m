From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] xdg-desktop-portal: 1.18.4 -> 1.20.0
Date: Mon, 10 Mar 2025 17:09:40 +0000
Message-ID: <387894.rc1987705975@nixpkgs.nixlore.dev>
In-Reply-To: <387894.patch.98b086d6d318@nixpkgs.nixlore.dev>
References: <387894@nixpkgs.nixlore.dev> <387894.patch.98b086d6d318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387894#discussion_r1987705975
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
> @@ -165,42 +160,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        installedTests = nixosTests.installed-tests.xdg-desktop-portal;
>  
>        validate-icon = runCommand "test-icon-validation" { } ''
> -        ${finalAttrs.finalPackage}/libexec/xdg-desktop-portal-validate-icon --sandbox 512 512 ${../../../applications/audio/zynaddsubfx/ZynLogo.svg} > "$out"
> +        ${finalAttrs.finalPackage}/libexec/xdg-desktop-portal-validate-icon --ruleset=desktop --sandbox --path=${../../../applications/audio/zynaddsubfx/ZynLogo.svg} > "$out"
>          grep format=svg "$out"
>        '';
>      };

I wonder if we should a test for the sound validator too. Though `TestNotification::test_sound_fd` already appears to fail if we remove the patch.

```nix
      validate-sound =
        let
          sound = fetchurl {
            url = "https://github.com/xiph/opus-website/raw/refs/heads/master/static/examples/ehren-paper_lights-96.opus";
            hash = "sha256-mX9aqiUo3oOSusP1kUDhqyS0kacASGl8jT3JHLQwDfM=";
          };
        in
        runCommand "test-sound-validation" { } ''
          ${finalAttrs.finalPackage}/libexec/xdg-desktop-portal-validate-sound --sandbox --path=${sound} > "$out"
          grep format=ogg/opus "$out"
        '';
```
