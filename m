From: "caffineehacker" <caffineehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add option for `HSA_OVERRIDE_GFX_VERSION`
Date: Wed, 24 Jul 2024 01:47:49 +0000
Message-ID: <321664.c2246703429@nixpkgs.nixlore.dev>
In-Reply-To: <321664@nixpkgs.nixlore.dev>
References: <321664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321664#issuecomment-2246703429
X-GitHub-Login: caffineehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > FYI - I think this may have broken existing users that set environmentVariables.HSA_OVERRIDE_GFX_VERSION since this now overwrites that value rather than defaulting to what the user had already set.
> 
> It only sets the value when the new option is set to something other than `null`.

Unfortunately that's not how lib.mkIf works. I believe you need to use lib.mkMerge if you're using lib.mkIf. For example, try running this in nix repl:

```
nix-repl> ({ b = 1; } // { b = lib.mkIf false 2; }).b
{ _type = "if"; condition = false; content = 2; }
```

b is no longer 1 even though lib.mkIf had false as the first argument. I won't have time to send a PR tonight, but I should tomorrow.
