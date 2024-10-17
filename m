From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: immich on aarch64-linux
Date: Thu, 17 Oct 2024 23:13:27 +0000
Message-ID: <347911.c2420820796@nixpkgs.nixlore.dev>
In-Reply-To: <347911@nixpkgs.nixlore.dev>
References: <347911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347911#issuecomment-2420820796
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Immich and pgvecto-rs build successfully if I override the `services.postgres.package` to use the version from unstable. Seems that I raised a false alarm — thanks a lot for looking into this.

Did you do anything different in this module?
```
{ pkgs, inputs, ... }:
{
  disabledModules = [ "services/web-apps/immich.nix" ];
  imports = [
    "${inputs.nixpkgs-unstable}/nixos/modules/services/web-apps/immich.nix"
  ];

  services.immich = {
    enable = true;
    package = pkgs.unstable.immich;
    openFirewall = true;
    host = "localhost";
  };

  services.postgresql.package = pkgs.unstable.postgresql;
}
```
