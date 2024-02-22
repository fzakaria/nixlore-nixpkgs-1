From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus: does not include openvswitch in path
Date: Thu, 22 Feb 2024 16:20:36 +0000
Message-ID: <290427.c1959798035@nixpkgs.nixlore.dev>
In-Reply-To: <290427@nixpkgs.nixlore.dev>
References: <290427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290427#issuecomment-1959798035
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, yes, I can reproduce it on unstable. Both with linux switches and with openvswitch switches.

Here is all of the configuration related to networking. You can see the commented lines would be how I set up the linux bridges when testing them.

  virtualisation.vswitch.enable = true;
  virtualisation.vswitch.resetOnStart = true;
  networking.useDHCP = false;
  networking.hostName = "boss";
#  networking.bridges.vmbr0.interfaces = [ "eth0" ];
  networking.iproute2.enable = true;
  networking.vswitches.vmbr0.interfaces.eth0.name = "eth0";
  networking.interfaces.vmbr0.ipv4.addresses = [{
    address = "192.168.0.2";
    prefixLength = 24;
  }];
  networking.interfaces.vmbr0.ipv4.routes = [{
    address = "0.0.0.0";
    prefixLength = 0;
    via = "192.168.0.1";
    options = {
      metric = "100";
    };
  }];
#  networking.bridges.vmbr1.interfaces = [ "eth1" ];
  networking.vswitches.vmbr1.interfaces.eth1.name = "eth1";
  networking.interfaces.vmbr1.ipv4.addresses = [{
    address = "192.168.1.2";
    prefixLength = 24;
  }];
  networking.interfaces.vmbr1.ipv4.routes = [{
    address = "0.0.0.0";
    prefixLength = 0;
    via = "192.168.1.1";
    options = {
      metric = "101";
    };
  }];
  boot.kernel.sysctl."net.ipv6.conf.eth2.disable_ipv6" = true;
  networking.firewall.enable = false;
  networking.nameservers = ["1.1.1.1" "8.8.8.8”];

> On Feb 23, 2024, at 0:57, Adam C. Stephens ***@***.***> wrote:
>
>
> If you are able, can you try and reproduce the bridge removal using nixos unstable?
>
> —
> Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/issues/290427#issuecomment-1959748830>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AAV7MGNY3NWUX22SVNIY5MLYU5TFLAVCNFSM6AAAAABDS7YWESVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTSNJZG42DQOBTGA>.
> You are receiving this because you authored the thread.
>
