From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-sabnzbd-exporter: disable DynamicUser
Date: Sun, 10 Dec 2023 18:36:01 +0000
Message-ID: <271751.c1849045185@nixpkgs.nixlore.dev>
In-Reply-To: <271751@nixpkgs.nixlore.dev>
References: <271751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271751#issuecomment-1849045185
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would suggest another way to handle secret file permission: use `LoadCredential` (`man systemd.exec`)

That works too, although I find it a bit unintuitive to use to be honest.

For comparison, what someone might put into their configuration.nix:

using SupplementaryGroups
```nix
services.prometheus.exporters.sabnzbd = {
  enable = true;
  servers = [{
    baseUrl = "http://localhost:8080";
    apiKeyFile = config.sops.secrets."sabnzbd_api_key".path;
  }];
};

systemd.services."prometheus-sabnzbd-exporter".serviceConfig = {
  SupplementaryGroups = "sabnzbd-exporter-secrets";
};

users.groups."sabnzbd-exporter-secrets" = { };

sops.secrets."sabnzbd_api_key" = {
  group = "sabnzbd-exporter-secrets";
  mode = "0040";
};
```
using LoadCredential
```nix
services.prometheus.exporters.sabnzbd = {
  enable = true;
  servers = [{
    baseUrl = "http://localhost:8080";
    apiKeyFile = "$CREDENTIALS_DIRECTORY/sabnzbd_api_key";
  }];
};

systemd.services."prometheus-sabnzbd-exporter".serviceConfig = {
  LoadCredential = "sabnzbd_api_key:${config.sops.secrets."sabnzbd_api_key".path}";
};

sops.secrets."sabnzbd_api_key" = { };
```
with this PR
```nix
services.prometheus.exporters.sabnzbd = {
  enable = true;
  servers = [{
    baseUrl = "http://localhost:8080";
    apiKeyFile = config.sops.secrets."sabnzbd_api_key".path;
  }];
};

sops.secrets."sabnzbd_api_key".owner = config.services.prometheus.exporters.sabnzbd.user;
```
Is there a benefit to running this particular service with `DynamicUser=true`? Otherwise I'd still like to get this merged, if that's okay.

Using LoadCredential directly in the module would also be possible and probably the most user friendly option, although it requires a bit more complexity for handling multiple server configurations. I could make another PR for this, if that's what the module's maintainer would prefer :)
