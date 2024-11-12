From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macmon: init at v0.3.3
Date: Tue, 12 Nov 2024 09:03:35 +0000
Message-ID: <354348.c2469960861@nixpkgs.nixlore.dev>
In-Reply-To: <354348@nixpkgs.nixlore.dev>
References: <354348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354348#issuecomment-2469960861
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schrobingus Something else I've just noticed - the package (being a new one), should be located in `pkgs/by-name/ma/macmon`, which is the new way forward.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md

If you put it elsewhere, like in this case, you need to add an entry to `all-packages.nix` file, otherwise the package won't be seen.

You can see this by running this in your `nixpkgs` checkout:

```
nix run "nixpkgs#nixpkgs-review" -- pr --print-result --systems "aarch64-darwin x86_64-darwin" 354348
```

(The PR review tool does not build the package as it cannot be seen, because of the missing `all-packages.nix` entry)
