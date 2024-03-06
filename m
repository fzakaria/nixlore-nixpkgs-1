From: "micaplush" <micaplush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swapDevices defining swap files should not be removed in the VM variant
Date: Wed, 06 Mar 2024 21:39:16 +0000
Message-ID: <293665.c1981835624@nixpkgs.nixlore.dev>
In-Reply-To: <293665@nixpkgs.nixlore.dev>
References: <293665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293665#issuecomment-1981835624
X-GitHub-Login: micaplush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming that's what you meant, I'm not totally sure but yeah, you could probably keep swap files with the default filesystem layout provided they are created and formatted somewhere before being activated (`boot.initrd.postDeviceCommands` comes to mind).

Filtering `swapDevices` to include only swap files (and drop partitions) is gonna be tough if not impossible though because both types of swap have a path in the `device` field. One simply points to a regular file while another points to a device file. And I'm pretty sure that's impossible to determine at evaluation time.

Maybe an alternative idea would be to introduce a new option to set swap devices in VM configurations specifically? I.e. something like `virtualisation.swapDevices` (analogous to `virtualisation.fileSystems`) which, if defined, takes precedence in a VM. In pseudocode, the order of precedence for swap devices would be:

```
if useDefaultFilesystems is true:
  if virtualisation.swapDevices is defined:
    virtualisation.swapDevices
  else:
    []
else:
  if virtualisation.swapDevices is defined:
    virtualisation.swapDevices
  else if swapDevices is defined:
    swapDevices
  else:
    []
```

Then you could place your swap files in `virtualisation.swapDevices` AND `swapDevices` and they will be present in both VMs and the real config. On the other hand, I'm also not sure if that's not way too complicated.
