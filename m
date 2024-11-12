From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `luarocks-packages-updater` script is flaky
Date: Tue, 12 Nov 2024 13:25:37 +0000
Message-ID: <339236.c2470525626@nixpkgs.nixlore.dev>
In-Reply-To: <339236@nixpkgs.nixlore.dev>
References: <339236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339236#issuecomment-2470525626
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

even after the rockspec update I get. 
```
wget 'https://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz'
--2024-11-12 13:54:55--  https://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz
Resolving www.inf.puc-rio.br (www.inf.puc-rio.br)... 139.82.16.205
Connecting to www.inf.puc-rio.br (www.inf.puc-rio.br)|139.82.16.205|:443... connected.
ERROR: cannot verify www.inf.puc-rio.br's certificate, issued by ‘CN=R10,O=Let's Encrypt,C=US’:
  Unable to locally verify the issuer's authority.
To connect to www.inf.puc-rio.br insecurely, use `--no-check-certificate'.
```

firefox doesn't seem to mind though but firefox embeds its own certficiate store I think.
I dont know how "lets encrypt" operates but I would assume it's one of the most dynamic out there ?
the `cacert` package is a tag NSS_3_104_RTM. The repo contains lots of tags but does that mean we need https://github.com/nss-dev/nss/tree/NSS_3_106_RTM ? I tried `nix-shell maintainers/scripts/update.nix --argstr package cacert` which didn't seem to do anything, so I updated the package to NSS_3_106_RTM but as it's a core package, I am afraid it's rebuilding the work.
Any insight @fpletz @lukegb ?
