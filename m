From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.go-camo: handleTest -> runTest, go-camo: link nixos test
Date: Wed, 09 Jul 2025 12:49:07 +0000
Message-ID: <423699.rc2194951923@nixpkgs.nixlore.dev>
In-Reply-To: <423699.patch.ffbaf47a7284@nixpkgs.nixlore.dev>
References: <423699@nixpkgs.nixlore.dev> <423699.patch.ffbaf47a7284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423699#discussion_r2194951923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -605,7 +605,7 @@ in
>    gns3-server = runTest ./gns3-server.nix;
>    gnupg = runTest ./gnupg.nix;
>    goatcounter = runTest ./goatcounter.nix;
> -  go-camo = handleTest ./go-camo.nix { };
> +  go-camo = import ./go-camo.nix { inherit runTest; };

```suggestion
  go-camo = runTest ./go-camo.nix { };
```
