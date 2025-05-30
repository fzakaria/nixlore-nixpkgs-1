From: "Doosty" <Doosty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Warpgate: init at 0.17.0
Date: Fri, 30 May 2025 00:08:06 +0000
Message-ID: <409821.c2920852785@nixpkgs.nixlore.dev>
In-Reply-To: <409821@nixpkgs.nixlore.dev>
References: <409821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409821#issuecomment-2920852785
X-GitHub-Login: Doosty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work, i tested on aarch64-linux, it builds and runs well but i have some suggestions regarding the module:
- we should use the nix module system to generate the yaml and have the settings be declarative. I pre-loaded the module with warpgate defaults (generated with `warpgate setup`), it still allows the user to override them and since all the settings are in a module option they can be transparently  `nix eval`ed and also seen on nix indexing websites
- in my opinion i think some of your options are not needed like stateDir, configFile, bindOnPrivilegedPorts. But maybe someone else can provide some feedback
- we can allow providing a file for the initial admin password

https://github.com/alemonmk/nixpkgs/blob/438e08fd641004faceb59ad9e62704b2a6bc7e12/nixos/modules/services/security/warpgate.nix

```nix
# this would then be how to call the module
  services.warpgate = {
    enable = true;
    initialAdminPassFile = builtins.path {path = pkgs.writeText "wg-admin-pass" "mypass123";}; # or a secure secret
    # settings = {  # optionally overriding the yaml configs
    #   ssh = {enable = true; listen = "[::]:2211";};
    #   http = {listen = "[::]:8011";};
    # };
  };
```
