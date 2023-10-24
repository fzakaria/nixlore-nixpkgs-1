From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Integration Tests on macOS: Remove some obstacles (ulimit, requiredSystemFeatures)
Date: Tue, 24 Oct 2023 17:49:41 +0000
Message-ID: <261694.rc1370601848@nixpkgs.nixlore.dev>
In-Reply-To: <261694.rc1365438510@nixpkgs.nixlore.dev>
References: <261694@nixpkgs.nixlore.dev> <261694.rc1365438510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261694#discussion_r1370601848
X-GitHub-Login: arianvp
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

Nested virtualization doesn't work if your run MacOS using `Virtualization.framework` instead of `hvf`. I also am pretty sure nested virtualization is not supported at all yet on M1 and M2
