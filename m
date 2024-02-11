From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks: 3.9.1 -> 3.9.2
Date: Sun, 11 Feb 2024 20:27:11 +0000
Message-ID: <288130.c1937860455@nixpkgs.nixlore.dev>
In-Reply-To: <288130@nixpkgs.nixlore.dev>
References: <288130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288130#issuecomment-1937860455
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as per pkgs/by-name check

>  pkgs.luarocks: This attribute is manually defined (most likely in pkgs/top-level/all-packages.nix), which is only allowed if the definition is of the form `pkgs.callPackage pkgs/by-name/lu/luarocks/package.nix { ... }` with a non-empty second argument.

this is probably due to this in all-packages.nix
```
  luarocks = luaPackages.luarocks;
  luarocks-nix = luaPackages.luarocks-nix;
```

maybe @infinisil can suggest a solution ?
