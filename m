From: "rv32ima" <rv32ima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Permissions for instance-specific folders on AWS EC2 AMIs are incorrect
Date: Mon, 14 Oct 2024 16:21:36 +0000
Message-ID: <348565.c2411714089@nixpkgs.nixlore.dev>
In-Reply-To: <348565@nixpkgs.nixlore.dev>
References: <348565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348565#issuecomment-2411714089
X-GitHub-Login: rv32ima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, my configuration for my system is:
```nix
{ pkgs, lib, modulesPath, ... }: 
{
  imports = ["${modulesPath}/virtualisation/amazon-image.nix"];

  config = {
    programs.fish.enable = true;

    services.openssh = {
      enable = true;
      settings.PasswordAuthentication = false;
      settings.KbdInteractiveAuthentication = false;
    };

    users.users."ellie" = {
      openssh.authorizedKeys.keys = [
        # wallsocket yubikey
        "ssh-rsa ..."
      ];
      isNormalUser = true;
      
      group = "wheel";
      shell = pkgs.fish;
      createHome = true;
    };
  }; 
}
```
So, nothing crazy. This should just work, right?
