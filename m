From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Integration Tests on macOS: Remove some obstacles (ulimit, requiredSystemFeatures)
Date: Wed, 18 Oct 2023 09:51:11 +0000
Message-ID: <261694.rc1363585288@nixpkgs.nixlore.dev>
In-Reply-To: <261694.patch.0020e46c8b1c@nixpkgs.nixlore.dev>
References: <261694@nixpkgs.nixlore.dev> <261694.patch.0020e46c8b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261694#discussion_r1363585288
X-GitHub-Login: Enzime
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
> +          ++ lib.optionals hostPkgs.stdenv.hostPlatform.isLinux [ "kvm" "nixos-test" ];

```suggestion
          ++ lib.optionals hostPkgs.stdenv.hostPlatform.isLinux [ "kvm" ];
```
