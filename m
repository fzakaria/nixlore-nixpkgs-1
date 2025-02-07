From: "poliorcetics" <poliorcetics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: source /etc/profile to account for changed PATH
Date: Fri, 07 Feb 2025 14:46:47 +0000
Message-ID: <365403.c2643140718@nixpkgs.nixlore.dev>
In-Reply-To: <365403@nixpkgs.nixlore.dev>
References: <365403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365403#issuecomment-2643140718
X-GitHub-Login: poliorcetics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm it works too!
```nix
  patchedNixpkgs =
    lib.warnIf (lib.version != "24.11pre-git")
      "Nixpkgs version ${lib.version} may not need the nixos-install patch anymore"
      (applyPatches {
        src = path;
        patches = [
          # Extracted from <https://github.com/NixOS/nixpkgs/pull/365403>
          ./nixos-install.patch
        ];
      });
  pkgs = import patchedNixpkgs { inherit system; };
```
and now I can build images using stable again, thanks a lot!
