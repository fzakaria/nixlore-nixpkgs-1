From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: only log hooks if $NIX_DEBUG >= 4
Date: Fri, 09 Aug 2024 07:07:40 +0000
Message-ID: <331560.c2277287769@nixpkgs.nixlore.dev>
In-Reply-To: <331560@nixpkgs.nixlore.dev>
References: <331560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331560#issuecomment-2277287769
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is an issue with the logging infra or nix, but I'm noticing some issues in `nix develop` mode:

```
mindavi@nixos-asus:~/nixpkgs$ nix develop -f default.nix xenPackages.xen_4_17
mindavi@nixos-asus:~/nixpkgs$ unpackPhase 
unpacking source archive /nix/store/hwh8vvj30w09w328hmpbkmmhjn034njn-xen-d530627
bash: "$NIX_LOG_FD": Bad file descriptor
source root is xen-d530627
bash: "$NIX_LOG_FD": Bad file descriptor
```
