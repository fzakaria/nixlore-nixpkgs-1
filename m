From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama does not use custom directory
Date: Tue, 10 Dec 2024 16:34:24 +0000
Message-ID: <357604.c2532232970@nixpkgs.nixlore.dev>
In-Reply-To: <357604@nixpkgs.nixlore.dev>
References: <357604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357604#issuecomment-2532232970
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, creating a user/group/home is not disabling `DynamicUser`, `PrivateUsers`, `RestrictNamespaces`, driving the unit crazy…

Here's a workaround for you, works for me with rocm:

```nix
{ config, lib, ... }:
{
  services.ollama = {
    enable = true;
    # ... your stuff goes here ...
    user = "ollama";
    group = "ai";
    home = "/var/lib/ollama";
  };
  systemd.services.ollama.serviceConfig =
    let
      cfg = config.services.ollama;
      ollamaPackage = cfg.package.override { inherit (cfg) acceleration; };
    in
    lib.mkForce {
      Type = "exec";
      ExecStart = "${lib.getExe ollamaPackage} serve";
      WorkingDirectory = cfg.home;
      SupplementaryGroups = [ "render" ];
    };
}
```
