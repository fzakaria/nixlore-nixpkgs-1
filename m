From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/amazon: drop
Date: Wed, 22 Nov 2023 18:28:26 +0000
Message-ID: <269240.c1823271369@nixpkgs.nixlore.dev>
In-Reply-To: <269240@nixpkgs.nixlore.dev>
References: <269240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269240#issuecomment-1823271369
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wrong about the ZFS image, I was able to finish building it just fine on bcc0da2607931f95903f9d0d64cc714fb7f9aa6b, though it did take a while:

```
$ nix-build nixos/release.nix -A amazonImageZfs.x86_64-linux
[...snip...]
++ mv /nix/store/b7avpbgx40qq46wm74ya0mwz00s1dk5q-nixos-amazon-image-24.05beta-420383.gfedcba-x86_64-linux/nixos.boot.vhd /nix/store/b7avpbgx40qq46wm74ya0mwz00s1dk5q-nixos-amazon-image-24.05beta-420383.gfedcba-x86_64-linux/nixos-amazon-image-24.05beta-420383.gfedcba-x86_64-linux.boot.vhd
++ mkdir -p /nix/store/b7avpbgx40qq46wm74ya0mwz00s1dk5q-nixos-amazon-image-24.05beta-420383.gfedcba-x86_64-linux/nix-support
++ echo 'file vpc /nix/store/b7avpbgx40qq46wm74ya0mwz00s1dk5q-nixos-amazon-image-24.05beta-420383.gfedcba-x86_64-linux/nixos-amazon-image-24.05beta-420383.gfedcba-x86_64-linux.boot.vhd'
++ echo 'file vpc /nix/store/b7avpbgx40qq46wm74ya0mwz00s1dk5q-nixos-amazon-image-24.05beta-420383.gfedcba-x86_64-linux/nixos-amazon-image-24.05beta-420383.gfedcba-x86_64-linux.root.vhd'
+++ /nix/store/v6r36lyl0c6cjd9n4d9vhqqwh1vrisdh-qemu-host-cpu-only-8.1.2/bin/qemu-img info --output json /nix/store/b7avpbgx40qq46wm74ya0mwz00s1dk5q-nixos-amazon-image-24.05beta-420383.gfedcba-x86_64-linux/nixos-amazon-image-24.05beta-420383.gfedcba-x86_64-linux.root.vhd
+++ /nix/store/bpjd8324a6qj34zxhn5asgvi8bpm9bb2-jq-1.7-bin/bin/jq '."virtual-size"'
+++ /nix/store/v6r36lyl0c6cjd9n4d9vhqqwh1vrisdh-qemu-host-cpu-only-8.1.2/bin/qemu-img info --output json /nix/store/b7avpbgx40qq46wm74ya0mwz00s1dk5q-nixos-amazon-image-24.05beta-420383.gfedcba-x86_64-linux/nixos-amazon-image-24.05beta-420383.gfedcba-x86_64-linux.boot.vhd
+++ /nix/store/bpjd8324a6qj34zxhn5asgvi8bpm9bb2-jq-1.7-bin/bin/jq '."virtual-size"'
++ /nix/store/bpjd8324a6qj34zxhn5asgvi8bpm9bb2-jq-1.7-bin/bin/jq -n --arg system_label 24.05beta-420383.gfedcba --arg system x86_64-linux --arg root_logical_bytes 3221471232 --arg boot_logical_bytes 1048707072 --arg boot_mode legacy-bios --arg root /nix/store/b7avpbgx40qq46wm74ya0mwz00s1dk5q-nixos-amazon-image-24.05beta-420383.gfedcba-x86_64-linux/nixos-amazon-image-24.05beta-420383.gfedcba-x86_64-linux.root.vhd --arg boot /nix/store/b7avpbgx40qq46wm74ya0mwz00s1dk5q-nixos-amazon-image-24.05beta-420383.gfedcba-x86_64-linux/nixos-amazon-image-24.05beta-420383.gfedcba-x86_64-linux.boot.vhd '{}
   | .label = $system_label
   | .boot_mode = $boot_mode
   | .system = $system
   | .disks.boot.logical_bytes = $boot_logical_bytes
   | .disks.boot.file = $boot
   | .disks.root.logical_bytes = $root_logical_bytes
   | .disks.root.file = $root
   '
/nix/store/b7avpbgx40qq46wm74ya0mwz00s1dk5q-nixos-amazon-image-24.05beta-420383.gfedcba-x86_64-linux
```


So at least this image doesn't seem broken to me :)
