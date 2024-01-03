From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edgedb: 3.4.0 -> 4.0.2
Date: Wed, 03 Jan 2024 22:06:33 +0000
Message-ID: <277193.c1876033104@nixpkgs.nixlore.dev>
In-Reply-To: <277193@nixpkgs.nixlore.dev>
References: <277193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277193#issuecomment-1876033104
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unlike what ofborg suggests, `${src}/Cargo.lock` comes into existence on my machine. I'm not a "nix-pert" enough to say whether it was realized from other builds or so.
> 
> ```
> $ nix-store --query --referrers-closure /nix/store/f1qwbypqxv2xvkqpqf25p4h49j6caaj3-source
> /nix/store/f1qwbypqxv2xvkqpqf25p4h49j6caaj3-source
> /nix/store/ajfzjh6wlq4dl2l58mzc6dbn7xk412va-cargo-vendor-dir
> ```
> 
> I guess I revert [00dcab4](https://github.com/NixOS/nixpkgs/pull/277193/commits/00dcab45bcdc0c0130ad3806b53d78e883d4b4c9) and then it's good to go? @kirillrdy @ranfdev

yeah sorry I forgot to follow up,

"${src}/Cargo.lock" will trigger import from derivation which is disabled in hydra/ofborg to speed up eval time.

you can test this locally by adding
``` 
          allow-import-from-derivation = false
```
into your nix.conf

so yes, revert devendering of lock file
