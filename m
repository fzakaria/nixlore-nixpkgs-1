From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gns3-server: can't add VMWare Templates
Date: Thu, 24 Oct 2024 20:14:02 +0000
Message-ID: <343278.c2436257355@nixpkgs.nixlore.dev>
In-Reply-To: <343278@nixpkgs.nixlore.dev>
References: <343278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343278#issuecomment-2436257355
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, is there any possibility to add the path for VMWare with a workaround until this issue gets resolved?

@MrSom3body Sure, looks like it is possible.

You can try the following GNS3 Server configuration:

```nix
services.gns3-server.settings."VMware" = {
  host_type = "ws";
  vmnet_start_range = 2;
  vmnet_end_range = 50;
  vmrun_path = "${pkgs.vmware-workstation}/bin/vmrun";
};
```

It should configure GNS3 to find the path to the vmrun executable.

You might also need to add the `gns3` system user into some kind of `vmware` group.

* https://docs.gns3.com/docs/using-gns3/administration/gns3-server-configuration-file/
* https://search.nixos.org/options?channel=unstable&show=services.gns3-server.settings
