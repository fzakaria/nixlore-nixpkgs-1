From: "DaKingof" <DaKingof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabridge: misbehaving plugins
Date: Fri, 31 Jan 2025 15:15:38 +0000
Message-ID: <375460.c2627589764@nixpkgs.nixlore.dev>
In-Reply-To: <375460@nixpkgs.nixlore.dev>
References: <375460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375460#issuecomment-2627589764
X-GitHub-Login: DaKingof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! That worked perfectly @kira-bruneau . I know a patch is waiting to be pushed that will resolve this issue. I read they didn't want to include it in the stable release. I don't remember their exact reasoning but it was something about making sure it's stable as the fix may introduce other issues. Either way, I really do appreciate your help, so thank you!

As for anyone else running into this issue. This is the full snippet of code I used to fix it. It will be handy until Wine pushes the fix for all of us downstream. Just put it at the top of your configuration.nix so it can be easily removed when the update for Wine lands. I added the surrounding text in the code snippet so any newbie will know exactly where it goes.

```
{
  config,
  pkgs,
  ...
}:

let # Remove code block after fix (start)
  pinnedWine =
    import
      (fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/da466ad.tar.gz";
        sha256 = "04wc7l07f34aml0f75479rlgj85b7n7wy2mky1j8xyhadc2xjhv5";
      })
      {
        system = pkgs.system;
        config = { }; # Omit or add necessary config options if required
      };
in # (end)

{ # Keep this curly bracket when Wine 10.x fixes GUI offest!

  nixpkgs.overlays = [ # Remove code block after fix (start)
    (self: super: {
      wineWowPackages = super.wineWowPackages // {
        staging = pinnedWine.wineWowPackages.staging;
        stagingFull = pinnedWine.wineWowPackages.staging;
      };
      yabridge = super.yabridge.override {
        wine = pinnedWine.wineWowPackages.staging;
      };
      yabridgectl = super.yabridgectl.override {
        wine = pinnedWine.wineWowPackages.staging;
      };
    })
  ]; # (end)

  imports = [
```
