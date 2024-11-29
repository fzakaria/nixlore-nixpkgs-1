From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts: Use `lib.packagesFromDirectoryRecursive`
Date: Fri, 29 Nov 2024 00:33:07 +0000
Message-ID: <359866.c2506886743@nixpkgs.nixlore.dev>
In-Reply-To: <359866@nixpkgs.nixlore.dev>
References: <359866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359866#issuecomment-2506886743
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran all package tests (except for `thumbnail`, which has a known-failing test) using
```nix
{
  pkgs ? import ./. { config = { allowAliases = false; allowUnfree = true; }; },
}:
let
  inherit (pkgs) lib;

  collectTests = as:
    if lib.isDerivation as then
      lib.attrValues as.passthru.tests or {}
    else if as.recurseForDerivations or false then
      lib.concatMap collectTests (lib.attrValues as)
    else
      []
    ;
in
pkgs.releaseTools.aggregate {
  name = "mpvScripts.*.tests";

  constituents = collectTests (pkgs.mpvScripts // { thumbnail = {}; });
}
```

(thanks @mkg20001 for pointing me towards `pkgs.releaseTools.aggregate`)
