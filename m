From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq outputs error everytime the graph content is edited
Date: Wed, 25 Sep 2024 01:11:36 +0000
Message-ID: <341683.c2372669205@nixpkgs.nixlore.dev>
In-Reply-To: <341683@nixpkgs.nixlore.dev>
References: <341683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341683#issuecomment-2372669205
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is also discussed in upstream: https://github.com/logseq/logseq/issues/10851

Confirmed that using a stable version can be a workaround.

Here is my nix flake code piece:

```nix
{ inputs, system, ... }:
{
  #Workaround: https://github.com/logseq/logseq/issues/10851
  environment.systemPackages =
  let
    pkgs-stable' = import inputs.nixos-stable {
      inherit system;
      config = {
        permittedInsecurePackages = [
          "electron-27.3.11"
        ];
      };
    };
  in
  [
    pkgs-stable'.logseq
  ];
}
```

but a bugfix is still wanted.
