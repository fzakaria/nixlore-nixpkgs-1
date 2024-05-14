From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: fails to start at aarch64-linux
Date: Tue, 14 May 2024 14:40:40 +0000
Message-ID: <295363.c2110425774@nixpkgs.nixlore.dev>
In-Reply-To: <295363@nixpkgs.nixlore.dev>
References: <295363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295363#issuecomment-2110425774
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My network configuration is this:

At `extraFlags`, for server, I use: `--disable-network-policy` (I haven't had the time to look into this.)

```
    networking.firewall = {
      #enable = lib.mkForce false; # Not used, for test only.
      #package = pkgs.iptables-legacy; # Not used, for test only.
      allowedUDPPorts = [
        53   # dns
        8472 # cni (flannel vxlan)
      ];
      allowedTCPPorts = [
        10250 # metrics server
        10443 # Workaround for: Liveness probe failed: Get "https://10.42.6.5:10250/livez": net/http: request canceled while waiting for connection (Client.Timeout exceeded while awaiting headers)
      ] ++ (lib.optionals cfg.master [
        6443 # k8s api
        2379 # etcd client requests
        2380 # etcd peer communication
      ]);
      trustedInterfaces = [ "cni+" ];
    };

    # https://github.com/NixOS/nixpkgs/issues/98766
    boot.kernelModules = [
      "br_netfilter"
      "ip_conntrack"
      "ip_vs"
      "ip_vs_rr"
      "ip_vs_wrr"
      "ip_vs_sh"
      "overlay"
    ];

    boot.kernel.sysctl = {
      "net.bridge-nf-call-ip6tables" = 1;
      "net.bridge-nf-call-iptables" = 1;
      "net.ipv4.ip_forward" = 1;
    };
```

Also test with firewall disabled to check for firewall issue.

Works for me on Raspberry Pi 4 (`aarch64-linux`).

I think, we should codify the routine for opening firewall and configuring kernel in the NixOS module. But this needs to be debated.
