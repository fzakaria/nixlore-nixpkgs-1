From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: create erofs with hard-dereference flag
Date: Wed, 23 Jul 2025 19:59:03 +0000
Message-ID: <395494.c3109958257@nixpkgs.nixlore.dev>
In-Reply-To: <395494@nixpkgs.nixlore.dev>
References: <395494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395494#issuecomment-3109958257
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Never mind, we need a tests that uses erofs, so something with `virtualisation.useNixStoreImage = true;`

```
nix-build --attr nixosTests.qemu-vm-store
```

uses that option, grep on the build log returns

```
❯ nix log /nix/store/a7h4m0kinklq8s2rb4s209icxpy53gdn-vm-test-run-qemu-vm-store | grep -i "Creating Nix Store"
imageReadOnly # Creating Nix store image...
imageWritable # Creating Nix store image...

❯ nix log /nix/store/a7h4m0kinklq8s2rb4s209icxpy53gdn-vm-test-run-qemu-vm-store | grep -i erofs
imageReadOnly # [    9.468154] erofs: (device vdb): mounted with root inode @ nid 36.
imageWritable # [   10.304783] erofs: (device vdb): mounted with root inode @ nid 36.
```
