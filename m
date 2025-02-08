From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: phoenix
Date: Sat, 08 Feb 2025 15:01:26 +0000
Message-ID: <379289.c2645757203@nixpkgs.nixlore.dev>
In-Reply-To: <379289@nixpkgs.nixlore.dev>
References: <379289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379289#issuecomment-2645757203
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

had a go at it, here is the nixos config I ended with:

```nix
{
  pkgs,
  ...
}:
let
  phoenix = pkgs.fetchzip {
    url = "https://codeberg.org/celenity/Phoenix/raw/tag/2025.02.01.1/archives/phoenix.zip";
    hash = "sha256-+eIcobl1OxM3P7DKeB0Pz1qdHNr2zXgnNBQ1SMaijEA=";
    stripRoot = false;
    # general.config.filename is hard-coded to mozilla.cfg in firefoxWrapper, so removing this setting:
    postFetch = ''
      sed -i '/general.config.filename/d' $out/phoenix.cfg $out/prefs/phoenix-desktop.js
    '';
  };
in
{
  environment.etc."firefox/defaults/pref/phoenix-desktop.js".source =
    "${phoenix}/prefs/phoenix-desktop.js";
  environment.etc."firefox/phoenix/userjs".source = "${phoenix}/userjs/linux";
  environment.etc."firefox/phoenix/configs".source = "${phoenix}/configs";

  nixpkgs.overlays = [
    (self: super: {
      firefox = super.firefox.override {
        extraPoliciesFiles = [ "${phoenix}/policies.json" ];
        extraPrefsFiles = [ "${phoenix}/phoenix.cfg" ];
      };
    })
  ];
}
```
