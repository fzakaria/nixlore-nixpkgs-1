From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: missing Xen Hypervisor chapter
Date: Sun, 06 Oct 2024 12:01:02 +0000
Message-ID: <343391.c2395412385@nixpkgs.nixlore.dev>
In-Reply-To: <343391@nixpkgs.nixlore.dev>
References: <343391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343391#issuecomment-2395412385
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting up Open vSwitch with scripted networking, main network interface added as bridge member and with static IP can result in weird behaviors. Reported as [346857](https://github.com/NixOS/nixpkgs/issues/346857).

However, when used in combination with systemd-networkd, the Open vSwitch and its corresponding module might be okay with it.

```nix
networking.useDHCP = false;
networking.useNetworkd = true;

systemd.network = {
  enable = true;
  networks = {
    "xenbr0" = {
      name = "xenbr0";
      address = [ "192.168.0.102/24" ];
      gateway = [ "192.168.0.1" ];
      dns = [ "192.168.0.1" ];
    };
  };
};

systemd.network.wait-online.ignoredInterfaces = [ "eno1" ];

virtualisation.vswitch = {
  enable = true;
  resetOnStart = true;
};

networking.vswitches.xenbr0 = {
  interfaces = {
    eno1 = {};
  };
};
```

By the way, there is no "real" support of Open vSwitch according to [Feature Request: systemd-networkd support for ovs (openvswitch) #2613](https://github.com/systemd/systemd/issues/2613). With a such setup, it's only telling systemd-networkd to work, waiting for the `xenbr0` to be created and then `eno1` added as a member. Either systemd-networkd and Open vSwitch would be okay later if `vif-openvswitch` adds more VIF members into the bridge on DomU creation.

One tiny thing I haven't figured out is, networkd would be "configuring" it forever.

```
[root@xen-dom0:~]# networkctl
IDX LINK       TYPE     OPERATIONAL SETUP
  1 lo         loopback carrier     unmanaged
  2 enp1s0     ether    enslaved    configuring
  3 enp2s0     ether    off         unmanaged
  4 eno1       ether    off         unmanaged
  5 enp4s0     ether    off         unmanaged
  6 ovs-system ether    off         unmanaged
  7 xenbr0     ether    routable    configured
  8 vif2.0     ether    enslaved    unmanaged
  9 vif1.0     ether    enslaved    unmanaged
 10 vif1.1     ether    enslaved    unmanaged

10 links listed.
```

This won't break anything but looked somehow imperfect. However, since network stacks are initialized on the bridge, `systemd.network.wait-online.ignoredInterfaces` should be set, or `systemd-networkd-wait-online.service` will wait forever as well, blocking future services/units from starting.
