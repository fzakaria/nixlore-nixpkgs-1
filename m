From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset.gitTracked` does not work with `--store`
Date: Thu, 25 Jan 2024 20:54:27 +0000
Message-ID: <283843.c1910980623@nixpkgs.nixlore.dev>
In-Reply-To: <283843@nixpkgs.nixlore.dev>
References: <283843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283843#issuecomment-1910980623
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a Flake-specific issue, consider:
```nix
{
  outputs = { ... }: {
    path = ./.;
    storeDir = builtins.storeDir;
  };
}
```
```
$ nix eval .#storeDir
"/nix/store"
$ nix eval .#path
/nix/store/f5dc7kgs97658c024mlnx0wn9j95ns91-source
$ nix eval .#storeDir --store /tmp/nix-store/
"/nix/store"
$ nix eval .#path --store /tmp/nix-store/
/tmp/nix-store/nix/store/f5dc7kgs97658c024mlnx0wn9j95ns91-source
```
I believe `--store` works by creating a Linux user namespace, bind mounting `/nix/store` to the alternate location. This is how it can justify returning `/nix/store` as the store directory. However then it should also make Nix path expressions use `/nix/store`, which doesn't appear to be the case.

Currently `lib.fileset` checks whether `builtins.storeDir` is a prefix of the given path, which obviously fails with the above. While we _could_ hack around this by trying to detect a `/nix/store/<hash>` _infix_ instead of just a prefix, I'd rather have the issue be resolved at the root.

Could you file this as an issue on https://github.com/NixOS/nix?
