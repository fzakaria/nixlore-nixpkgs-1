From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.cli.toGNUCommandLine: incorrect/inconsistent behavior
Date: Sun, 04 May 2025 17:57:26 +0000
Message-ID: <404121.c2849339708@nixpkgs.nixlore.dev>
In-Reply-To: <404121@nixpkgs.nixlore.dev>
References: <404121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404121#issuecomment-2849339708
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible to modify the `mkList` option to alter the behaviour of the generator:
```nix
lib.cli.toGNUCommandLine
  {
    mkList =
      let
        mkOptionName = k: if builtins.stringLength k == 1 then "-${k}" else "--${k}";
      in
      k: v:
      if (!(lib.allUnique v) && (builtins.elem true v) && ((builtins.length v) > 1)) then
        builtins.genList (_: mkOptionName k) (builtins.length v)
      else
        builtins.tail (lib.intersperse (mkOptionName k) ([ "dummy" ] ++ v));
  }
  {
    verbose = [
      true
      true
    ];
    type = [
      "type1"
      "type2"
    ];
  }
# Generates the following:
# [
#   "--verbose"
#   "--verbose"
#   "--type"
#   "type1"
#   "--type"
#   "type2"
# ]
```
But it's insane to expect anyone to write something as brittle and cursed as that, especially when you can't reuse `mkOption` or any of the other auxiliary functions. This function really needs to be refactored into something easier to handle.
