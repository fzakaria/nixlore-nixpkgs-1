From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: flake.nix
Date: Tue, 25 Jun 2024 20:33:24 +0000
Message-ID: <322451.c2189918164@nixpkgs.nixlore.dev>
In-Reply-To: <322451@nixpkgs.nixlore.dev>
References: <322451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322451#issuecomment-2189918164
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, this is why I avoid using others' flakes when possible. But the linked PR should fix it.

You can also fix it on your end by adding the following to the `inputs` attrset:
```nix
  nix-citizen.inputs.systems.url = "github:nix-systems/default";
```

followed by `nix flake update systems` or `nix flake lock --update-input systems`, depending on your version of `nix`.
