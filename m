From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: avoid bash argument list size limit
Date: Mon, 01 Jan 2024 11:26:14 +0000
Message-ID: <277949.c1873285508@nixpkgs.nixlore.dev>
In-Reply-To: <277949@nixpkgs.nixlore.dev>
References: <277949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277949#issuecomment-1873285508
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw some interesting path issues here: 

```bash
error: getting status of '/nix/store/invgr43j5mgqpvkc72iddamjagirqgr0-nixos/modules/nix/store/5mgg6b53r261gf32c4gx3b5a0j2475al-source/nixos/modules/config/appstream.nix': No such file or directory
```

It seems like the `modulePath` is different from the path of `docModules` so the prefix is not removed. I am using flake+colmena so it might be some from toolchain while I am not sure exactly sure how `documentation.nix` works and do further debug, thus leaving a note here.
