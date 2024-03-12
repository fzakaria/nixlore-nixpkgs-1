From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The type for options.services.unbound.settings is too narrow
Date: Tue, 12 Mar 2024 12:34:23 +0000
Message-ID: <295126.c1991550246@nixpkgs.nixlore.dev>
In-Reply-To: <295126@nixpkgs.nixlore.dev>
References: <295126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295126#issuecomment-1991550246
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that approach will inevitably have us playing whack-a-mole with edge cases.

In theory, I would suggest something to the tune of

```nix
  options.services.unbound.settings = lib.mkOption {
    type = with lib.types;
      let validTypes = oneOf [ int str bool float (listOf validTypes) (lazyAttrsOf validTypes)];
      in attrsOf validTypes;
  };
```
But IIUC that has potential to break stuff because `lazyAttrsOf` is weird.

There's a version of this approach that limits recursion to some arbitrary depth, then we could use `attrsOf`, but that's very ad-hoc...
