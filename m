From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] satyrographosInstallHook: init
Date: Mon, 03 Mar 2025 10:37:11 +0000
Message-ID: <372555.c2693939208@nixpkgs.nixlore.dev>
In-Reply-To: <372555@nixpkgs.nixlore.dev>
References: <372555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372555#issuecomment-2693939208
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium

I have implemented a PoC for SATySFi build support. We can compile `.saty` with packages in the shell made by the following `shell.nix` program.
Sorry to bother you when you're busy, could you review this pull request?

```nix
{ pkgs ? import ../nixpkgs {} }:
pkgs.mkShell {
  buildInputs = with pkgs; [
    (satysfi.override {
      packages = with pkgs.satysfiPackages; [
        fss
      ];
    })
  ];
}
```
