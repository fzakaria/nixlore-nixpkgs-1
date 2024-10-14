From: "Keksgesicht" <Keksgesicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tuxedo-keyboard: fix compilation for kernel 6.10 and 6.11
Date: Mon, 14 Oct 2024 20:00:19 +0000
Message-ID: <336633.c2412100394@nixpkgs.nixlore.dev>
In-Reply-To: <336633@nixpkgs.nixlore.dev>
References: <336633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336633#issuecomment-2412100394
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WhiteBlackGoose. I tested you method myself and it compiles.

Your error message still mentions `tuxedo-keyboard`. You probably did not use the correct nixpkgs commit when you tested this.

In my `flake.nix` I use something like this to test the currently unmerged PR:
```nix
{
  inputs = {
    nixpkgs-master = {
      type = "github";
      owner = "NixOS";
      repo = "nixpkgs";
      ref = "master";
      rev = "c5989b0173fa669297d1f92cee201cf77aa6c3eb";
    };
  };

  outputs = {
    nixpkgs-master,
  }@inputs: {
    nixosConfigurations = {
      "myMachineName" = nixpkgs-master.lib.nixosSystem {
      };
    };
  };
}
```
