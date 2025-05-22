From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Branch `nixpkgs-25.05-darwin` use 25.11 version while build
Date: Thu, 22 May 2025 20:44:09 +0000
Message-ID: <409677.c2902521825@nixpkgs.nixlore.dev>
In-Reply-To: <409677@nixpkgs.nixlore.dev>
References: <409677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409677#issuecomment-2902521825
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're missing an explicit `nix-darwin` flake input. Add it.

```nix
inputs.nix-darwin = {
  url = "github:nix-darwin/nix-darwin/nix-darwin-25.05";
  inputs.nixpkgs.follows = "nixpkgs";
};
```

PS this also has nothing to do with nixpkgs; in the future you can ask on https://discourse.nixos.org if you need help with your config.
