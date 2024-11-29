From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Fri, 29 Nov 2024 19:45:41 +0000
Message-ID: <354535.rc1863892997@nixpkgs.nixlore.dev>
In-Reply-To: <354535.patch.97ed6b4565e7@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev> <354535.patch.97ed6b4565e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#discussion_r1863892997
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -223,11 +229,12 @@ rec {
>        -nographic -no-reboot \
>        -device virtio-rng-pci \
>        -virtfs local,path=${storeDir},security_model=none,mount_tag=store \
> +      -virtfs local,path=/build,security_model=none,mount_tag=sa \

Hmm, this isn't backwards compatible and creates quite a few annoyances. Right now, it breaks disko, see https://github.com/nix-community/disko/issues/900

```
Formatting 'main.raw', fmt=raw size=10737418240
qemu-kvm: -virtfs local,path=/build,security_model=none,mount_tag=sa: cannot initialize fsdev 'sa': failed to open '/build': No such file or directory
```

The other paths in this invocation are configurable, but `/build` requires me to do a `switch_root` before. I would like to allow adding a custom prefix in front of this path. I'll submit a PR for this.
