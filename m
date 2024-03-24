From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra_unstable: 2023-12-24 -> 2024-03-08, use nix_2_20
Date: Sun, 24 Mar 2024 21:11:10 +0000
Message-ID: <297392.rc1536911707@nixpkgs.nixlore.dev>
In-Reply-To: <297392.rc1536910992@nixpkgs.nixlore.dev>
References: <297392@nixpkgs.nixlore.dev> <297392.rc1536910992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297392#discussion_r1536911707
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hydra/common.nix b/nixos/tests/hydra/common.nix
> @@ -36,13 +36,6 @@
>        '';
>      };
>      services.postfix.enable = true;
> -    nix = {
> -      distributedBuilds = true;
> -      buildMachines = [{
> -        hostName = "localhost";
> -        systems = [ system ];

I think remote machines are somehow differently configured/merged and localhost is no longer a valid remote builder or so. I am not sure, the symptom was, that hydra couldn't build things and they failed with no error message.
