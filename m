From: "DionTimmermann" <DionTimmermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/onlyoffice: add extraConfig
Date: Sat, 12 Oct 2024 18:57:48 +0000
Message-ID: <317225.c2408661054@nixpkgs.nixlore.dev>
In-Reply-To: <317225@nixpkgs.nixlore.dev>
References: <317225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317225#issuecomment-2408661054
X-GitHub-Login: DionTimmermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each time the onlyoffice systemd service is started, the default.json file is copied over from the store and modified based on your service settings. This is the hacky stuff @SuperSandro2000 mentioned and the reason your modification to `/run/onlyoffice/config/default.json` are reset on each reboot.

However, onlyoffice also looks for a local.json file in the same folder as default.json. This local.json file should only contain the settings that actually are different from the default settings. The onlyoffice documentation actually seems to suggests to use the local.json file, see: https://helpcenter.onlyoffice.com/installation/docs-developer-configuring.aspx

For me, adding the following to my config worked nicely:
```nix
systemd.services.onlyoffice-docservice =
  let
    createLocalDotJson = pkgs.writeShellScript "onlyoffice-prestart2" ''
      umask 077
      mkdir -p /run/onlyoffice/config/

      cat >/run/onlyoffice/config/local.json <<EOL
      {
        "wopi": {
          "enable": true
        }
      }
      EOL
    '';
  in
  {
    serviceConfig.ExecStartPre = [ createLocalDotJson ];
  };
```
This approach just adds a second pre-start script that creates the local.json. Since this script and the one form the service definition both execute `mkdir -p /run/onlyoffice/config/`, it should not even matter which script is run first.
