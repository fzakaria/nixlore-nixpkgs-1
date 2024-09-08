From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Sun, 08 Sep 2024 16:28:08 +0000
Message-ID: <324911.rc1749286446@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1730203231@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1730203231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1749286446
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -224,229 +923,152 @@ in
>          (isYes "XEN_BALLOON")
>          (isYes "XEN_SCRUB_PAGES")
>        ];
> +    };
>  
> +    # Enable the xen:/// connection in virt-manager by default if the user has the module enabled.
> +    programs.dconf.profiles.user.databases = lib.lists.optional config.programs.virt-manager.enable [

Edit: NVM, I should have looked in /var/log/libvirt/libxl/libxl-driver.log, virt-manager works with the patch above.

Tried to use updated virt-manager, still doesn't seem to work, I wonder if this is some misconfiguration on my side, or the packaging issue?

```
Unable to complete install: 'internal error: libxenlight failed to create new domain 'fedora''

Traceback (most recent call last):
  File "/nix/store/k26cji2r4i9mw8g2bcdnpfin4yj74mxl-virt-manager-4.1.0/share/virt-manager/virtManager/asyncjob.py", line 72, in cb_wrapper
    callback(asyncjob, *args, **kwargs)
  File "/nix/store/k26cji2r4i9mw8g2bcdnpfin4yj74mxl-virt-manager-4.1.0/share/virt-manager/virtManager/createvm.py", line 2008, in _do_async_install
    installer.start_install(guest, meter=meter)
  File "/nix/store/k26cji2r4i9mw8g2bcdnpfin4yj74mxl-virt-manager-4.1.0/share/virt-manager/virtinst/install/installer.py", line 695, in start_install
    domain = self._create_guest(
             ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/k26cji2r4i9mw8g2bcdnpfin4yj74mxl-virt-manager-4.1.0/share/virt-manager/virtinst/install/installer.py", line 637, in _create_guest
    domain = self.conn.createXML(initial_xml or final_xml, 0)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/szask286pnlfnq6cf199j91l0604lnns-python3.12-libvirt-10.5.0/lib/python3.12/site-packages/libvirt.py", line 4545, in createXML
    raise libvirtError('virDomainCreateXML() failed')
libvirt.libvirtError: internal error: libxenlight failed to create new domain 'fedora'
```

I don't see any error in libvirtd logs, and xen itself is working correctly, I can create VMs with `xl create` just fine.
