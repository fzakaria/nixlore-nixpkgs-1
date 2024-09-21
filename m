From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: Ensure 9pnet_virtio module is loaded for shared dirs
Date: Sat, 21 Sep 2024 20:59:48 +0000
Message-ID: <343574.c2365318178@nixpkgs.nixlore.dev>
In-Reply-To: <343574@nixpkgs.nixlore.dev>
References: <343574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343574#issuecomment-2365318178
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur Yes, but these are not dependencies of the `9p` module.

```
$ modinfo 9p
....
depends:        9pnet,netfs
...

$ modinfo 9pnet
...
depends:        netfs
...

$ modinfo 9pnet_virtio
...
depends:        virtio,9pnet,virtio_ring
...
```

So just trying to mount the file system won't load the virtio drivers.
