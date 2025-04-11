From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ghostty: Error When Installing Through nix-env
Date: Fri, 11 Apr 2025 22:34:38 +0000
Message-ID: <397822.c2798122375@nixpkgs.nixlore.dev>
In-Reply-To: <397822@nixpkgs.nixlore.dev>
References: <397822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397822#issuecomment-2798122375
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix profile install nixpkgs#kitty` works while `nix profile install nixpkgs#ghostty` produces an error:

```
error: An existing package already provides the following file:

         /nix/store/ijbbn9d0j4jp00njldzwp7cq0lzbgw3r-ghostty-1.1.3-terminfo/share/terminfo/g/ghostty

       This is the conflicting file from the new package:

         /nix/store/ijbbn9d0j4jp00njldzwp7cq0lzbgw3r-ghostty-1.1.3-terminfo/share/terminfo/g/ghostty

       To remove the existing package:

         nix profile remove flake:nixpkgs#legacyPackages.x86_64-linux.ghostty

       The new package can also be installed next to the existing one by assigning a different priority.
       The conflicting packages have a priority of 5.
       To prioritise the new package:

         nix profile install flake:nixpkgs#legacyPackages.x86_64-linux.ghostty --priority 4

       To prioritise the existing package:

         nix profile install flake:nixpkgs#legacyPackages.x86_64-linux.ghostty --priority 6
```

Setting `--priority` merely changes the number in the error.
