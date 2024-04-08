From: "tschai-yim" <tschai-yim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-utils: add relativeLocation in toExtensionJson
Date: Mon, 08 Apr 2024 06:04:44 +0000
Message-ID: <279400.c2041929348@nixpkgs.nixlore.dev>
In-Reply-To: <279400@nixpkgs.nixlore.dev>
References: <279400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279400#issuecomment-2041929348
X-GitHub-Login: tschai-yim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this be merged pls? It works exactly as expected and fixes the icon issue in VSCode. 

Unfortunately because of recent updates `github:js6pak/nixpkgs/vscode-extensionJson-relativeLocation`'s `vscode-utils` is no longer directly compatible with `nixpkgs/nixos-unstable` making the following overlay throw an error:
```nix
nixpkgs.overlays = [
  (self: super: {
    vscode-utils = pkgs-vscode-icon-fix.vscode-utils;
  })
];
```

Edit: Merged both of them in `github:tschai-yim/nixpkgs/vscode-extensionJson-relativeLocation` fixing the overlay
