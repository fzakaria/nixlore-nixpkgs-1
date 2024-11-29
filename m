From: "alxistr" <alxistr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qemu fails to start when told to use bridged networking.
Date: Fri, 29 Nov 2024 03:58:23 +0000
Message-ID: <311807.c2507048780@nixpkgs.nixlore.dev>
In-Reply-To: <311807@nixpkgs.nixlore.dev>
References: <311807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311807#issuecomment-2507048780
X-GitHub-Login: alxistr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this problem too with attaching to bridges in every scenario when root isn't involved. 

1. shell:

```
qemu-kvm -netdev bridge,id=gw,br=qemubr -device virtio-net,netdev=gw
failed to create tun device: Operation not permitted
qemu-kvm: -netdev bridge,id=gw,br=qemubr: bridge helper failed
```

`qemu-bridge-helper` has setuid though:

```
getfacl /run/wrappers/bin/qemu-bridge-helper
getfacl: Removing leading '/' from absolute path names
# file: run/wrappers/bin/qemu-bridge-helper
# owner: root
# group: root
# flags: s--
user::r-x
group::--x
other::--x
```

But qemu uses different path apparently. 
As workaround it helps to pass a correct one explicitly. It's a custom `$QEMU_OPTS` anyway.

`qemu-kvm -netdev bridge,id=gw,br=qemubr,helper=/run/wrappers/bin/qemu-bridge-helper -device virtio-net,netdev=gw`

2. With `virt-manager` and a connection to `qemu:///session` (`qemu:///system` works fine)

This could be solved by adding a bridge to `virtualisation.libvirtd.allowedBridges` as it was mentioned above.
