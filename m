From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchYarnDeps: fix by deduplicating requests
Date: Fri, 23 Aug 2024 17:54:27 +0000
Message-ID: <336784.c2307551920@nixpkgs.nixlore.dev>
In-Reply-To: <336784@nixpkgs.nixlore.dev>
References: <336784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336784#issuecomment-2307551920
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a minimal repro for the general `fetchYarnDeps` issue I'm trying to fix:

```nix
{ writeText, fetchYarnDeps, ... }:
let
  yarnLock = writeText "yarn.lock" ''
    "green-turtle@git://github.com/bergos/green-turtle.git#master", "green-turtle@https://github.com/csarven/green-turtle#master":
      version "1.4.0"
      resolved "https://github.com/csarven/green-turtle#081ae1c39591e7502ac5f9c121253e18122d2a71"
  '';
in
fetchYarnDeps { inherit yarnLock; }
```

This fails with normal nixpkgs, but suceeds with my fix.

The `yarn.lock` file is simply a snippet from https://github.com/linkeddata/dokieli/blob/a5624b2ae9db124501812e3ba56ced44553b58e5/yarn.lock
