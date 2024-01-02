From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri.service: remove ProtectHome, relax ProtectSystem
Date: Tue, 02 Jan 2024 17:10:03 +0000
Message-ID: <275024.c1874303894@nixpkgs.nixlore.dev>
In-Reply-To: <275024@nixpkgs.nixlore.dev>
References: <275024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275024#issuecomment-1874303894
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

until this is merged, one can fix it by adding the following in their nixos configuration:

```nix
{ pkgs, ... }: {
  systemd.user.services.lorri.serviceConfig = {
    ProtectSystem = pkgs.lib.mkForce "full";
    ProtectHome = pkgs.lib.mkForce false;
  };
}
```
