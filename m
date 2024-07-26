From: "mcrocker" <mcrocker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mkdocs-awesome-pages-plugin
Date: Fri, 26 Jul 2024 21:23:16 +0000
Message-ID: <329191.c2253525924@nixpkgs.nixlore.dev>
In-Reply-To: <329191@nixpkgs.nixlore.dev>
References: <329191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329191#issuecomment-2253525924
X-GitHub-Login: mcrocker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this works for the use-case that this bug was originally created to resolve. ✔️ ⭐ 

```nix
let
  pkgs = import (builtins.fetchGit {
       name = "nixos-unstable-2024-07-25T04-27-0500"; # Fixes Bug #329191 for mkdocs-awesome-pages-plugin
       url = https://github.com/nixos/nixpkgs/;
       rev = "11054378584b9ff970b521c05cb432705c1eb0ec";
 }) {};
in pkgs.mkShell {
  packages = [
    (pkgs.python3.withPackages (python-pkgs: [
      python-pkgs.mkdocs
      python-pkgs.mkdocs-awesome-pages-plugin
      # several other packages specific to my use-case that are irrelevant in this context 😉 
    ]))
  ];
}
```

Since this was first tested, there has been another nixpkgs-unstable build reported on [Nix Channel Status](https://status.nixos.org/) that could be used (with the more compact fetchTarball buildtin) instead of the merge commit hash, but the most recent one has a "Build problem" badge, so I stuck with the merge hash for reporting.

@phaer: Thanks very much for getting this done so quickly.  Also the work-around derivation snippet you provided was above and beyond the call of duty. I would not have been able to get that syntax right myself at this stage in my Nix journey. Unfortunately, it conflicted with some other plugins I was using, but I still learned a lot from it. Thanks again, I appreciate your efforts 🥇 .
