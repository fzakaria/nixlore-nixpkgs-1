From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gns3-server: fix ubridge support
Date: Wed, 05 Jun 2024 04:22:11 +0000
Message-ID: <303442.c2148826029@nixpkgs.nixlore.dev>
In-Reply-To: <303442@nixpkgs.nixlore.dev>
References: <303442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303442#issuecomment-2148826029
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
DeviceAllow = [
  "/dev/net/tun rw"
  "/dev/net/tap rw"
] ++ lib.optionals flags.enableLibvirtd [
  "/dev/kvm"
];
```

is also required for ubridge to work (because it requires access to nio tap devices).

I will also check whether this configuration works with KVM, QEMU and Docker.
