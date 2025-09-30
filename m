From: "nell26" <nell26@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gns3-server: gns3 server fails to find qemu binary when running as a service
Date: Tue, 30 Sep 2025 07:52:45 +0000
Message-ID: <395811.c3350480452@nixpkgs.nixlore.dev>
In-Reply-To: <395811@nixpkgs.nixlore.dev>
References: <395811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395811#issuecomment-3350480452
X-GitHub-Login: nell26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
services.gns3-server = {
  enable = true;
  ubridge.enable = true;
  log.debug = true;
};

systemd.services.gns3-server.serviceConfig = {
  DeviceAllow = [ "/dev/kvm" ];
  SupplementaryGroups = [ "kvm" ];
  PrivateDevices = false;
  Environment = [ "PATH=/run/current-system/sw/bin:/usr/bin:/bin" ];
};
```
```
environment.systemPackages = with pkgs; [
    qemu
    gns3-gui
    gns3-server
    ubridge
    inetutils # telnet
];
```

NixOS 25.05 (Warbler), 6.12.43-hardened1
