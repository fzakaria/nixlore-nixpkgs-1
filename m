From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qemu: enable canokey by default
Date: Thu, 16 May 2024 00:31:44 +0000
Message-ID: <311914.c2113696562@nixpkgs.nixlore.dev>
In-Reply-To: <311914@nixpkgs.nixlore.dev>
References: <311914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311914#issuecomment-2113696562
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the impact on closure size is minimal

`canokey-qemu`'s closure (31.5M) is smaller than the rounding errors of QEMU's (1.5G). The outputs of `nix path-info -S -h` is the same and you need to remove that `-h` to see the difference.

```
/nix/store/qz1n0j1c47crdj67zybn8lymbiryw14d-qemu-8.2.3   1653097944
/nix/store/yji397fspxvawqfiyx47kkfvkk46rfpa-qemu-8.2.3   1652325560
```
