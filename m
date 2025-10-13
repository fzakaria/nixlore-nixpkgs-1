From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Pangolin stack
Date: Mon, 13 Oct 2025 09:05:45 +0000
Message-ID: <400124.c3396538643@nixpkgs.nixlore.dev>
In-Reply-To: <400124@nixpkgs.nixlore.dev>
References: <400124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400124#issuecomment-3396538643
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use sops-nix as well. Here's an excerpt of my config:
```nix
{ config, ... }:
{
  services.pangolin = {
    enable = true;
    openFirewall = true;
    letsEncryptEmail = "acme@sigmasquadron.net";
    baseDomain = "sigmasquadron.net";
    environmentFile = config.sops.secrets."pangolin/env".path;
  };
  sops.secrets."pangolin/env".restartUnits = [ "pangolin.service" ];
}
```
In my `secrets.yaml`, I have the following:
```yaml
pangolin:
    env: |
        SERVER_SECRET=redacted
```
