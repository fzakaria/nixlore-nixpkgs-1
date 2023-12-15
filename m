From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frp: use toml configFile
Date: Fri, 15 Dec 2023 11:51:03 +0000
Message-ID: <274418.c1857762109@nixpkgs.nixlore.dev>
In-Reply-To: <274418@nixpkgs.nixlore.dev>
References: <274418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274418#issuecomment-1857762109
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should definitely be mentioned in the release notes. Since these are options within a submodule, I think stuff like `mkRemovedOptionModule` might be ineffective.

I guess it would be possible to add an assertion/warning that there shouldn't be any setting names containing `_`?

```nix
assertions = [
  {
    message = "Something something new format....";
    assertion = let
      containsUnderscoresRecursive = foldlAttrs (acc: name: value:
        acc
        || (match ".*_.*" name != null)
        || (if isAttrs value then containsUnderscoresRecursive value else false)
      ) false;
    in !(containsUnderscoresRecursive cfg.settings);
  }
];
```
