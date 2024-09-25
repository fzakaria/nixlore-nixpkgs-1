From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: attrsWith named placeholder
Date: Wed, 25 Sep 2024 11:57:47 +0000
Message-ID: <344216.c2373878236@nixpkgs.nixlore.dev>
In-Reply-To: <344216@nixpkgs.nixlore.dev>
References: <344216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344216#issuecomment-2373878236
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking something along the lines of
```nix
attrsWith {
  name = "username";
  itemType = submoduleWith { modules = [ <...> ]; };
  # or, perhaps later:
  # itemTypeFunction = name: submoduleWith { modules = f name; specialArgs = g name; };
  # and perhaps later:
  # lazy = true;
};
```
This is more extensible and will let us cover `lazyAttrsOf` as well.

Also, instead of `attrsWith` we could do `dict`, because a submodule value is also an attrset but very different. (See also the issue and the defintiion of **dictionary** in https://nix.dev/manual/nix/2.24/development/json-guideline)
