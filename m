From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry-kwallet: init at 3.03, kwalletcli: autoformat
Date: Mon, 16 Jun 2025 09:38:07 +0000
Message-ID: <344299.c2975828670@nixpkgs.nixlore.dev>
In-Reply-To: <344299@nixpkgs.nixlore.dev>
References: <344299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344299#issuecomment-2975828670
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's nothing wrong with this approach as such, but it is going to be much faster to just build it locally:

```nix
{ lib, runCommandLocal, kwalletcli }:

let
  bin = "pinentry-kwallet";
  bin' = lib.getExe' kwalletcli bin;

in
runCommandLocal bin {
    pname = "pinentry-kwallet";
    inherit (kwalletcli) version;
    meta = {
      description = "Pinentry program for GnuPG that uses KWallet to store passphrases";
      mainProgram = bin;
      inherit (kwalletcli.meta) homepage license maintainers platform ;
    };
} ''
    mkdir -p $out/bin
    test -e ${bin'}
    ln -s ${bin'} $out/bin/${bin}
  ''
```
