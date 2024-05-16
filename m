From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add thunderbird policies
Date: Thu, 16 May 2024 14:01:12 +0000
Message-ID: <311669.rc1603411888@nixpkgs.nixlore.dev>
In-Reply-To: <311669.rc1602744171@nixpkgs.nixlore.dev>
References: <311669@nixpkgs.nixlore.dev> <311669.rc1602744171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311669#discussion_r1603411888
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/thunderbird.nix b/nixos/modules/programs/thunderbird.nix
> @@ -0,0 +1,97 @@
> [...]
> +    environment.etc =
> +      let
> +        policiesJSON = policyFormat.generate "thunderbird-policies.json" { inherit (cfg) policies; };
> +      in
> +      lib.mkIf (cfg.policies != { }) { "thunderbird/policies/policies.json".source = "${policiesJSON}"; };
> +
> +    programs.thunderbird.policies = {
> +      DisableAppUpdate = true;

But isn't policy already a freeform submodule?

The following config:
Details
```nix
{ ... }:
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  services.xserver.enable = true;

  services.xserver.desktopManager.xfce.enable = true;
  users.users.alice = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    initialPassword = "test";
  };
  programs.thunderbird = {
    enable = true;
    preferences = {
      "mailnews.wraplength" = 80;
      "mail.pane_config.dynamic" = 2;
      "mail.biff.play_sound" = false;
      "mail.chat.play_sound" = false;
    };
    policies = {
      "DisableTelemetry" = true;
      "Preferences" = {
        "mail.SpellCheckBeforeSend" = {
          Value = false;
          Status = "default";
        };
      };
    };
  };
  system.stateVersion = "23.11";
}
```
Produces the following policies.json:
Details
```json
{
  "policies": {
    "DisableAppUpdate": true,
    "DisableTelemetry": true,
    "Preferences": {
      "mail.SpellCheckBeforeSend": {
        "Status": "default",
        "Value": false
      },
      "mail.biff.play_sound": {
        "Status": "locked",
        "Value": false
      },
      "mail.chat.play_sound": {
        "Status": "locked",
        "Value": false
      },
      "mail.pane_config.dynamic": {
        "Status": "locked",
        "Value": 2
      },
      "mailnews.wraplength": {
        "Status": "locked",
        "Value": 80
      }
    }
  }
}
```
Correctly merging the preferenceStatus and preferences values into the freeform policies field
