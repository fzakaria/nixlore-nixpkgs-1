From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/samba, kdePackages.kdenetwork-filesharing: wire up usershares
Date: Fri, 12 Sep 2025 15:06:08 +0000
Message-ID: <355031.c3285652265@nixpkgs.nixlore.dev>
In-Reply-To: <355031@nixpkgs.nixlore.dev>
References: <355031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355031#issuecomment-3285652265
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh good point, thanks! So now (after adding the user to the `samba` group) it works locally (samba appears in network), but not from other computers in the same local network. Any idea why? My config is:

```
{ pkgs, config, ... }: {
  services.samba = {
    usershares.enable = true;
    enable = true;
    openFirewall = true;
    settings = {
      global = {
        "workgroup" = "WORKGROUP";
        "server string" = "smbnix";
        "netbios name" = "smbnix";
    };
  };

  # To be discoverable with windows
  services.samba-wsdd = {
    enable = true;
    openFirewall = true;
  };

  # Make sure your user is in the samba group
  users.users.YOURUSER = {
    isNormalUser = true;
    extraGroups = [ "samba" ];
  };
}
```
I also have elsewhere in my config avahi-related stuff like:
```
  # services.avahi.reflector = true;
  users.users.leo.extraGroups = [ "scanner" "lp" ];
  ### Client: you can use printers shared by others
  services.avahi.enable = true;
  # Important to resolve .local domains of printers, otherwise you get an error
  # like  "Impossible to connect to XXX.local: Name or service not known":
  services.avahi.nssmdns4 = true;

  ### Server: you can share your printer to others
  services.avahi.publish.enable = true;
  services.avahi.publish.userServices = true;
  services.printing.browsing = true;
  services.printing.listenAddresses = [ "*:631" ]; # Not 100% sure this is needed and you might want to restrict to the local network
  services.printing.defaultShared = false; # If you want

```
