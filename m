From: "chkpwd" <chkpwd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostscript-10.04.0
Date: Wed, 20 Nov 2024 20:13:11 +0000
Message-ID: <355377.c2489458754@nixpkgs.nixlore.dev>
In-Reply-To: <355377@nixpkgs.nixlore.dev>
References: <355377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355377#issuecomment-2489458754
X-GitHub-Login: chkpwd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elsbrock @carlocab I'm sorry, but I'm failing to understand how we should approach this. 

Below is a snippet of the problematic nix code. If I'm not supposed to pass the env to the command, what am I supposed to do?

Do I create an overlay instead?

Example:

```nix
{
  lib,
  pkgs,
  config,
  ...
}:
let
  inherit (lib) mkEnableOption mkIf;
  cfg = config.local.packages;
in
{
  options.local.packages = {
    enableDevTools = mkEnableOption "Enable dev tools";
  };

  config = mkIf cfg.enableDevTools {
    environment.systemPackages = with pkgs; [...];

    users.users.${config.crossSystem.username}.packages = with pkgs; [
      terraform
      (python312.withPackages (ps: [
        ps.pip
        ps.ansible-core
      ]))
      ansible-lint # Fails because of this
    ];
  };
}
```
