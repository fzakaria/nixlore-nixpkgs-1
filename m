From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.05: EC2 Instance Status Check failure when using gp3 volumes and enabling cloud-init
Date: Tue, 19 Dec 2023 09:08:41 +0000
Message-ID: <268986.c1862379258@nixpkgs.nixlore.dev>
In-Reply-To: <268986@nixpkgs.nixlore.dev>
References: <268986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268986#issuecomment-1862379258
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cloud-init also runs its own DHCP client as part of the discovery process. Because cloud-init runs so early, there is often no network stack available, so it configures the network interface, just to be able to query the metadata service. That code was refactored in April, which might explain why the behaviour changed between releases.

EC2 has two data sources: EC2 and Ec2Local. And the local one does DHCP discovery. See https://github.com/canonical/cloud-init/blob/967104088db0e9724096e3776c9c31ccbb3f97cb/cloudinit/sources/DataSourceEc2.py#L128-L147

One thing you can try is to restrict the list of data sources. That also generally also helps speed up the boot as it doesn't have to go through the whole list:

```nix
services.cloud-init.settings.datasource_list = [ "Ec2" ];
services.cloud-init.settings.datasource.Ec2 = { };
```

Other things to try would be to enable `systemd.network.enable` and `boot.initrd.systemd.network.enable`.

One side note: if `services.cloud-init.enable` is enabled, turn off `virtualisation.amazon-init` as it is also consuming from the metadata server.
