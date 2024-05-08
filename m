From: "masozzi" <masozzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxc: added option for unprivileged containers
Date: Wed, 08 May 2024 20:33:12 +0000
Message-ID: <310088.c2101377529@nixpkgs.nixlore.dev>
In-Reply-To: <310088@nixpkgs.nixlore.dev>
References: <310088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310088#issuecomment-2101377529
X-GitHub-Login: masozzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

> Is this for allowing unprivileged users to run containers, or for allowing containers themselves to be unprivileged?

As unprivileged user you can create unprivileged containers. That said, the user/group need to be able to connect to the lxc bridge. As example my current config:
```
  virtualisation = {
    lxc = {
      enable = true;
      unpriv = true;
      systemConfig = '''';
      defaultConfig = ''
        lxc.net.0.type = veth
        lxc.net.0.link = lxcbr0
        lxc.net.0.flags = up
        lxc.net.0.hwaddr = 00:16:3e:xx:xx:xx
      '';
      usernetConfig = ''
        teo veth lxcbr0 10
      '';
    };
  };
```
The `usernetConfig` option lets you configure which user/group can access the bridge (`lxcbr0` in this case). Everything is described in the `lxc-usernet` man page.

> Would you be willing to write a nixos test for lxc to verify that this provides the desired behavior?

This is my first time writing a package for nixos, but i can certainly try. it'll take me some time tho.

The only doubt that i have is that the file `${pkgs.lxc}/libexec/lxc/lxc-net` (can be found here https://github.com/lxc/lxc/blob/a1d2ec8657e52c4efd2a8d018f2f2f0d5e94afb9/config/init/common/lxc-net.in#L10) has some default config for creating the bridge; this config can be overwritten with a file that is usually under `/etc/default/lxc`. Should this file be added as option (kinda like `usernetConfg` or rather separate options? Also, the bridge can be created manually, but `lxc-net.service` is a very helpful script.
