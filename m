From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Integration Tests on macOS: Remove some obstacles (ulimit, requiredSystemFeatures)
Date: Tue, 17 Oct 2023 20:13:13 +0000
Message-ID: <261694.rc1362707948@nixpkgs.nixlore.dev>
In-Reply-To: <261694.patch.0020e46c8b1c@nixpkgs.nixlore.dev>
References: <261694@nixpkgs.nixlore.dev> <261694.patch.0020e46c8b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261694#discussion_r1362707948
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -33,7 +33,10 @@ in
>        derivation = hostPkgs.stdenv.mkDerivation {
>          name = "vm-test-run-${config.name}";
>  
> -        requiredSystemFeatures = [ "kvm" "nixos-test" ];
> +        requiredSystemFeatures =
> +          if hostPkgs.stdenv.hostPlatform.isDarwin
> +            then []
> +            else [ "kvm" "nixos-test" ];

```suggestion
        requiredSystemFeatures = lib.optionals hostPkgs.stdenv.hostPlatform.isLinux [ "kvm" "nixos-test" ];
```
