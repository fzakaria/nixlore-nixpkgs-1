From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Integration Tests on macOS: Remove some obstacles (ulimit, requiredSystemFeatures)
Date: Fri, 20 Oct 2023 12:43:55 +0000
Message-ID: <261694.rc1366924831@nixpkgs.nixlore.dev>
In-Reply-To: <261694.rc1365438510@nixpkgs.nixlore.dev>
References: <261694@nixpkgs.nixlore.dev> <261694.rc1365438510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261694#discussion_r1366924831
X-GitHub-Login: tfc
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

Yes this seems much better. However, it will take some time until that change is normally available on macos machines.... can we make this a follow up in some months?
