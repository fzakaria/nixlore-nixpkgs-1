From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Lokinet (23.11)
Date: Mon, 27 Nov 2023 23:36:46 +0000
Message-ID: <270515.c1828807141@nixpkgs.nixlore.dev>
In-Reply-To: <270515@nixpkgs.nixlore.dev>
References: <270515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270515#issuecomment-1828807141
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's already fixed with https://github.com/NixOS/nixpkgs/pull/269920, but it hasn't been merged in unstable/23.11 yet. You can fix it by doing the following in the meantime :

In your flake.nix, add this input :
```nix
inputs = {
  nixpkgs-269920.url = "github:NixOS/nixpkgs/pull/269920/head";
};
```

In the file where you have the lokinet service enabled, add the following `package` option :
```nix
services.lokinet = {
  enable = true;
  package = inputs.nixpkgs-269920.legacyPackages.${pkgs.system}.lokinet
};
```
