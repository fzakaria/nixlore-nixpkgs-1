From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: split router into a separate file and remove `with lib;` antipattern
Date: Sat, 16 Mar 2024 21:55:51 +0000
Message-ID: <296500.rc1527288553@nixpkgs.nixlore.dev>
In-Reply-To: <296500.patch.080c08d3c1d6@nixpkgs.nixlore.dev>
References: <296500@nixpkgs.nixlore.dev> <296500.patch.080c08d3c1d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296500#discussion_r1527288553
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -581,8 +581,8 @@ in {
>    netbird = handleTest ./netbird.nix {};
>    neo4j = handleTest ./neo4j.nix {};
>    netdata = handleTest ./netdata.nix {};
> -  networking.networkd = handleTest ./networking.nix { networkd = true; };
> -  networking.scripted = handleTest ./networking.nix { networkd = false; };
> +  networking.networkd = handleTest ./networking/networkd-and-scripted.nix { networkd = false; };
> +  networking.scripted = handleTest ./networking/networkd-and-scripted.nix { networkd = true; };

I think you accidentally switched the booleans.
```suggestion
  networking.networkd = handleTest ./networking/networkd-and-scripted.nix { networkd = true; };
  networking.scripted = handleTest ./networking/networkd-and-scripted.nix { networkd = false; };
```
