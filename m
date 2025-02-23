From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Phoenix & Dove: init at 2025.02.21.1
Date: Sun, 23 Feb 2025 08:55:06 +0000
Message-ID: <380398.c2676715218@nixpkgs.nixlore.dev>
In-Reply-To: <380398@nixpkgs.nixlore.dev>
References: <380398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380398#issuecomment-2676715218
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my nixpkgs? What do you mean?

Sorry, not obvious if you are new to nixos, I meant building your nixos machine from a nixpkgs fork that would include this PR commits. This usually mean migrating your config from using a nixpkgs channel to using a flake input : https://phip1611.de/blog/migrate-stock-nixos-configuration-to-flake/

But if your are using the out-of-the-box `configuration.nix` you can try phoenix (and dove) by adding a file `phoenix.nix` alongside it, with this content:
```nix
{
  pkgs,
  ...
}:
let
  version = "2025.02.21.1";
  phoenix = pkgs.fetchzip {
    url = "https://codeberg.org/celenity/Phoenix/raw/tag/${version}/archives/phoenix.zip";
    hash = "sha256-YFziMQiw0xAcMfjHQacz42zYDg9OihordfD7kRqYgPo=";
    stripRoot = false;
    # general.config.filename is hard-coded to mozilla.cfg in wrapFirefox, so removing this setting:
    postFetch = ''
      sed -i '/general.config.filename/d' $out/phoenix.cfg $out/prefs/phoenix-desktop.js
    '';
  };
  dove = pkgs.fetchzip {
    url = "https://codeberg.org/celenity/Dove/raw/tag/${version}/archives/dove.zip";
    hash = "sha256-wlFC9TMlMqMYCTFSiJ0JUUKi3hd6vRcNRovkAh3BSps=";
    stripRoot = false;
    # general.config.filename is hard-coded to mozilla.cfg in wrapFirefox, so removing this setting:
    postFetch = ''
      sed -i '/general.config.filename/d' $out/dove.cfg $out/prefs/dove.js
    '';
  };
in
{
  
  programs.firefox.policies =
    (builtins.fromJSON (builtins.readFile "${phoenix}/policies.json")).policies;
  environment.etc."firefox/defaults/pref/phoenix-desktop.js".source =
    "${phoenix}/prefs/phoenix-desktop.js";
  environment.etc."firefox/phoenix/userjs".source = "${phoenix}/userjs/linux";
  environment.etc."firefox/phoenix/configs".source = "${phoenix}/configs";

  environment.etc."thunderbird/defaults/pref/dove.js".source = "${dove}/prefs/dove.js";

  nixpkgs.overlays = [
    (self: super: {
      # Alternatively, use programs.firefox options, but this way also works for home-manager:
      firefox = super.firefox.override {
        extraPoliciesFiles = [ "${phoenix}/policies.json" ];
        extraPrefsFiles = [ "${phoenix}/phoenix.cfg" ];
      };

      thunderbird = super.thunderbird.override {
        extraPoliciesFiles = [ "${dove}/policies.json" ];
        extraPrefsFiles = [ "${dove}/dove.cfg" ];
      };
    })
  ];
}
```
Then import it from your `configuration.nix`, eg.:
```nix
  imports = [
    ./hardware-configuration.nix
    ./phoenix.nix
  ];
```
