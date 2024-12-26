From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: don't require network-online.target for multi-user.taget v2
Date: Thu, 26 Dec 2024 02:34:43 +0000
Message-ID: <365809.c2562090272@nixpkgs.nixlore.dev>
In-Reply-To: <365809@nixpkgs.nixlore.dev>
References: <365809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365809#issuecomment-2562090272
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change appears to break NetworkManager on my system. It does not start automatically unless I manually add `systemd.targets.network-online.wantedBy = [ "multi-user.target" ];` back to my configuration. Otherwise I need to manually start the service before it comes up and connects to the network. Here's the relevant configuration:

```nix
networking.networkmanager ={
  enable = true;
  plugins = with pkgs; [
    networkmanager-openvpn
    networkmanager-openconnect
    networkmanager-vpnc
  ];
  unmanaged = [ "interface-name:ve-*" ];
};
```

And to be honest, I see zero difference in login speed between the two configurations.

Does something need to be changed with NetworkManager to get it working properly again?

EDIT: Okay, so setting the target to be on `NetworkManager` rather than `network-online` seems to fix the issue as well. Unfortunately I'm not familiar enough with the services here to determine if there's any sort of issue with this:

```nix
systemd.services.NetworkManager.wantedBy = [ "multi-user.target" ];
```

@rnhmjoj - Any idea if the above solution has any issues?
