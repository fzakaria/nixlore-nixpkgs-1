From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seaweedfs: init
Date: Tue, 05 Nov 2024 21:41:21 +0000
Message-ID: <353890.c2458203493@nixpkgs.nixlore.dev>
In-Reply-To: <353890@nixpkgs.nixlore.dev>
References: <353890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353890#issuecomment-2458203493
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/user-attachments/assets/6a90e07d-5a9d-4625-9c56-815574e69209)

Some information in how to use : 

This is for single Node use : 
```
# Configuration master
  services.seaweedfs.master = {
    enable = true;
    ip = "192.168.0.185";  # IP locale
    ipBind = "0.0.0.0";
    port = 9333;
    peers = [
      "192.168.0.185:9333"  # Local IP
    ];
  };

  # Configuration volume
  services.seaweedfs.volume = {
    enable = true;
    ip = "192.168.0.185";  # IP locale
    ipBind = "0.0.0.0";
    port = 8080;
    master =  [
      "192.168.0.185:9333"  # Local IP
    ];
  };

  # Configuration filer
  services.seaweedfs.filer = {
    enable = true;
    ip = "192.168.0.185";  # IP locale
    ipBind = "0.0.0.0";
    port = 8888;
    master =  [
      "192.168.0.185:9333"  # Local IP
    ];
  };

```

This is for multi Node use : 
```
# In the other node (192.168.0.186)
services.seaweedfs = {
  master = {
    enable = true;
    ip = "192.168.0.186";
    ipBind = "0.0.0.0";
    port = 9333;
    peers = [
      "192.168.0.185:9333"  # First node
      "192.168.0.186:9333"  # 2 node
      "192.168.0.187:9333"  # 3 node
    ];
  };

  volume = {
    enable = true;
    ip = "192.168.0.186";
    ipBind = "0.0.0.0";
    port = 8080;
    master = [
      "192.168.0.185:9333"  # First node
      "192.168.0.186:9333"  # 2 node
      "192.168.0.187:9333"  # 3 node
    ];
  };

  filer = {
    enable = true;
    ip = "192.168.0.186";
    ipBind = "0.0.0.0";
    port = 8888;
    master = [
      "192.168.0.185:9333"  # First node
      "192.168.0.186:9333"  # 2 node
      "192.168.0.187:9333"  # 3 node
    ];
  };
};
```
and  add in first node : 

```
services.seaweedfs.master = {
  peers = [
    "192.168.0.185:9333"
    "192.168.0.186:9333"
    "192.168.0.187:9333"
  ];
};
```
For mount seaweedfs : 

```
systemd.services.mount-seaweedfs = {
    description = "Mount SeaweedFS";
    wantedBy = [ "multi-user.target" ];
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    
    serviceConfig = {
      Type = "simple";
      ExecStartPre = ''
        ${pkgs.coreutils}/bin/mkdir -p /mnt/seaweedfs
        ${pkgs.coreutils}/bin/mkdir -p /var/cache/weedfs-cache
      '';
      ExecStart = ''
        ${pkgs.seaweedfs}/bin/weed mount \
          -filer=192.168.0.185:8888,192.168.0.186:8888,192.168.0.187:8888 \
          -dir=/mnt/seaweedfs \
          -allowOthers \
          -cacheDir=/var/cache/weedfs-cache \
          -cacheCapacityMB=1000
      '';
      ExecStop = "${pkgs.fuse}/bin/fusermount -u /mnt/seaweedfs";
      Restart = "always";
      RestartSec = "10s";
      User = "root";  # needed for mount
    };
  };

  # create persistant cache
  systemd.tmpfiles.rules = [
    "d /var/cache/weedfs-cache 0755 root root -"
    ];
```
