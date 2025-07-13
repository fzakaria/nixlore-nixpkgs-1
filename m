From: "Kaukov" <Kaukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XIVLauncher doesn't have access to GameMode
Date: Sun, 13 Jul 2025 20:32:52 +0000
Message-ID: <317406.c3067286759@nixpkgs.nixlore.dev>
In-Reply-To: <317406@nixpkgs.nixlore.dev>
References: <317406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317406#issuecomment-3067286759
X-GitHub-Login: Kaukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to fix it by applying an overlay. This can be added to the official package. The idea came from a PR that was opened - #396815

```nix
# in configuration.nix
nixpkgs.overlays = [
  (
    final: prev: {
      xivlauncher = prev.xivlauncher.overrideAttrs (
        postFixup =
        let
          steam-run =
            (pkgs.steam.override {
              extraPkgs = pkgs: [ pkgs.libunwind ] ++ lib.optional config.programs.gamemode.enable pkgs.gamemode;
              extraProfile = ''
                unset TZ
              '';
            }).run;
        in
        ''
          substituteInPlace $out/bin/XIVLauncher.Core \
            --replace-fail 'exec' 'exec ${steam-run}/bin/steam-run'

        wrapProgram $out/bin/XIVLauncher.Core --prefix GST_PLUGIN_SYSTEM_PATH_1_0 ":" "$GST_PLUGIN_SYSTEM_PATH_1_0"
        # the reference to aria2 gets mangled as UTF-16LE and isn't detectable by nix: https://github.com/NixOS/nixpkgs/issues/220065
        mkdir -p $out/nix-support
        echo ${pkgs.aria2} >> $out/nix-support/depends
      '';
    }
  )
];
```
