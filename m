From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Sun, 23 Mar 2025 10:40:45 +0000
Message-ID: <391544.c2746139345@nixpkgs.nixlore.dev>
In-Reply-To: <391544@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#issuecomment-2746139345
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > cc: @inclyc Do you want to integrate this into nixd after its merged?
> 
> Apologies, but I haven’t fully grasped the specific improvements introduced by this PR or what LSPs would be able to achieve once it’s merged. Could you provide some insights with a step-by-step example in `nix-repl`?

Of course sorry for the confusion.
Here is an example:

```nix-repl
# Lets create a simple nixosSystem evaluation like this.
myEval = nixos { fileSystems."/" = {}; } 
#   'options.valueMeta': now contains meta Information about the value
#   i.e. types.attrsOf has 'attrs'. 
#   Below is an attrsOf submodule option which allows access to the sub options (also recursively) now.
nix-repl> myEval.options.fileSystems.valueMeta.attrs."/".options
{
  _module = { ... };
  autoFormat = { ... };
  autoResize = { ... };
  depends = { ... };
  device = { ... };
  enable = { ... };
  encrypted = { ... };
  formatOptions = { ... };
  fsType = { ... };
  label = { ... };
  mountPoint = { ... };
  neededForBoot = { ... };
  noCheck = { ... };
  options = { ... };
  overlay = { ... };
  stratis = { ... };
}
```

Previously this option had only `myEval.options.fileSystems.getSubOptions loc`. Which was a function and would only return `staticModules` which are incomplete and wouldn't reveal the actual information. 

Now you can introspect i.e. `highestPrio` or `value` (or whatever you like) within the option tree without any hassle.
