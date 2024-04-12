From: "ivarmedi" <ivarmedi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation-de: 2.2.1 -> 3.0.2
Date: Fri, 12 Apr 2024 18:08:49 +0000
Message-ID: <299298.c2052235880@nixpkgs.nixlore.dev>
In-Reply-To: <299298@nixpkgs.nixlore.dev>
References: <299298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299298#issuecomment-2052235880
X-GitHub-Login: ivarmedi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @TimoVerbrugghe! No, sorry. I can't reproduce. Can you double check your patch file, or perhaps pull it directly from Github if it was manually copy pasted:

```
curl -LO https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/by-name/em/emulationstation-de/001-add-nixpkgs-retroarch-cores.patch
```

For reference, I have the following which works:

```
{ pkgs, ... }:
let
  emulationstation-de-3 = pkgs.callPackage ../packages/emulationstation-de/package.nix { };
in
{
  users.users.emulator = {
    isNormalUser = true;
    packages = with pkgs; [
      emulationstation-de-3
      [...]
    ];
  };
}
```

with `../packages/emulationstation-de` containing the two files from nixpkgs (with the modifications from this PR). Nothing has changed with regards to the patch, so I think it might be on your end. Hope that helps!
