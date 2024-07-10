From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Knot-dns backup gives error: (unknown system error)
Date: Wed, 10 Jul 2024 11:10:18 +0000
Message-ID: <325996.c2220231392@nixpkgs.nixlore.dev>
In-Reply-To: <325996@nixpkgs.nixlore.dev>
References: <325996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325996#issuecomment-2220231392
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is possible to override in NixOS config by
```nix
  systemd.services.knot.serviceConfig.ProtectSystem = lib.mkForce "true";
```

EDIT: `"full"` should also work instead of `"true"`.  It's just the `"strict"` value that causes this issue, if I read the docs right.
