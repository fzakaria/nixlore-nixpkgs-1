From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_xen: sync with xen meta attributes
Date: Sun, 25 Aug 2024 17:36:56 +0000
Message-ID: <337253.c2308935527@nixpkgs.nixlore.dev>
In-Reply-To: <337253@nixpkgs.nixlore.dev>
References: <337253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337253#issuecomment-2308935527
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we need to keep EOL versions of Xen in nixpkgs?
Ok, got it, misunderstood the original intent.

Perhaps, this will show the intention better?
```nix
maintainers = let
  qemuMaintainers = with maintainers; [ eelco qyliss ];
  xenMaintainers = xen.meta.maintainers;
  unmaintained = enableXen && xenMaintainers == [];
  maintainers = qemuMaintainers ++ optionals enableXen xenMaintainers;
in optionals !unmaintained maintainers;
```
