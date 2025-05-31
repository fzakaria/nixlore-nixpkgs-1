From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Sat, 31 May 2025 10:02:58 +0000
Message-ID: <402112.c2924830897@nixpkgs.nixlore.dev>
In-Reply-To: <402112@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#issuecomment-2924830897
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a VM test in my flake that runs the diffusion/workflow and puts the result in the nix store as a png, and I have fetcher functions in my flake, and a nixosModule that uses them. It's definitely nicer to have it in Nixpkgs, but the upstream program is very buggy and subject to a great amount of unstable changes, which makes it a poor fit for nixpkgs.

Your installPhase will just break when they add a new folder to comfyui's upstream sources, unless you maintain this list. I automate this in my derivation by doing this

```
  supportedFolders = lib.attrNames (builtins.readDir (comfyuiPackages.comfyui-unwrapped.src + "/models"));
```

This reads the ad-hoc data structure that the comfyui developer has chosen to create in `/models`. They are using empty folders to represent supported data types. You `cp` each one manually, which means when the developer adds a folder upstream, it will have to be manually reconciled by hand in nixpkgs, which isn't a good idea. 

https://github.com/comfyanonymous/ComfyUI/tree/master/models 

https://github.com/nixified-ai/flake/blob/master/flake-modules/projects/comfyui/pkgs/comfyui/package.nix#L18-L19
