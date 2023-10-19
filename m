From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Integration Tests on macOS: Remove some obstacles (ulimit, requiredSystemFeatures)
Date: Thu, 19 Oct 2023 15:05:30 +0000
Message-ID: <261694.rc1365706164@nixpkgs.nixlore.dev>
In-Reply-To: <261694.rc1365438510@nixpkgs.nixlore.dev>
References: <261694@nixpkgs.nixlore.dev> <261694.rc1365438510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261694#discussion_r1365706164
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -33,7 +33,8 @@ in
>        derivation = hostPkgs.stdenv.mkDerivation {
>          name = "vm-test-run-${config.name}";
>  
> -        requiredSystemFeatures = [ "kvm" "nixos-test" ];
> +        requiredSystemFeatures = [ "nixos-test" ]
> +          ++ lib.optionals hostPkgs.stdenv.hostPlatform.isLinux [ "kvm" ];

Nix PR:
- https://github.com/NixOS/nix/pull/9187
