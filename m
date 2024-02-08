From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/stub-ld: init module"
Date: Thu, 08 Feb 2024 13:14:46 +0000
Message-ID: <287246.c1934103299@nixpkgs.nixlore.dev>
In-Reply-To: <287246@nixpkgs.nixlore.dev>
References: <287246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287246#issuecomment-1934103299
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting seems extreme. Problems appear to be rather rare, and do have solutions for those having them, even if they aren't particularly ergonomic. If nothing else, this is always an option:
```nix
{ lib, modulesPath, ... }:
{
  disabledModules = [ (modulesPath + "/config/ldso.nix") ];
  options.environment.ldso = lib.mkOption { type = lib.types.unspecified; };
  options.environment.ldso32 = lib.mkOption { type = lib.types.unspecified; };
}
```

Also, keep in mind that reverting would break the config of anyone who explicitly disabled it when it came out, since the option would cease to exist.

Finally, this isn't even the right commit to revert. It's the `ldso.nix` module that has created issues.
