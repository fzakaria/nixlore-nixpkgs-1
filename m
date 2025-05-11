From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: add the systemd-ssh-proxy include directive to the Host * block
Date: Sun, 11 May 2025 11:49:25 +0000
Message-ID: <405967.r2831370183@nixpkgs.nixlore.dev>
In-Reply-To: <405967@nixpkgs.nixlore.dev>
References: <405967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405967#pullrequestreview-2831370183
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good to me!

tested with this wonderful command:
```shell
qemu-kvm \
    -m 2G \
    -drive if=virtio,format=raw,file="$(fd .iso "$(nix-build --expr '(import ("${fetchTarball { url = "https://github.com/NixOS/nixpkgs/archive/refs/pull/405967/merge.tar.gz"; }}/nixos/release.nix") {}).iso_minimal.x86_64-linux')")",media=cdrom \
    -nic none \
    -device vhost-vsock-pci,guest-cid=3 \
    -smbios type=11,value="io.systemd.credential:ssh.authorized_keys.root=$(cat ~/.ssh/id_ed25519.pub)"

# another terminal
ssh root@vsock/3
```

Reviewed-by: NyCodeGHG <NyCodeGHG@users.noreply.github.com>
