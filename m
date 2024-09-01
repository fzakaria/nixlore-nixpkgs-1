From: "voidzero" <voidzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc: breaking changes between version 5.21.0 and 6.0.1
Date: Sun, 01 Sep 2024 18:27:24 +0000
Message-ID: <338793.c2323451498@nixpkgs.nixlore.dev>
In-Reply-To: <338793@nixpkgs.nixlore.dev>
References: <338793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338793#issuecomment-2323451498
X-GitHub-Login: voidzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @adamcstephens sure, but I'm not certain which config?

Here is how I install lxc and lxd from my flake:

```
  virtualisation = {
    docker = {
      enable = true;
      logDriver = "syslog";
    };

    lxd = {
      enable = true;
      recommendedSysctlSettings = true;
      package = pkgs.unstable.lxd-lts;
      lxcPackage = pkgs.unstable.lxc;
    };

    lxc.lxcfs.enable = true;

    libvirtd = {
      enable = true;
      qemu = {
        package = pkgs.qemu_kvm;
        swtpm.enable = true;
        verbatimConfig = ''
          user = "myuser"
          group = "kvm"
          namespaces = []
        '';
      };
      allowedBridges = [ "br0" "br1" ];
    };
  };

```

I don't have /etc/lxc nor /etc/lxd. Maybe you can point me into the right direction?
