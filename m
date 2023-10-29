From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: provide a global timeout
Date: Sun, 29 Oct 2023 11:46:15 +0000
Message-ID: <262839.rc1375421272@nixpkgs.nixlore.dev>
In-Reply-To: <262839.patch.a0dc17bd5720@nixpkgs.nixlore.dev>
References: <262839@nixpkgs.nixlore.dev> <262839.patch.a0dc17bd5720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262839#discussion_r1375421272
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -29,25 +38,26 @@ in
> [...]
> -        name = "vm-test-run-${config.name}";
> +    rawTestDerivation = hostPkgs.stdenv.mkDerivation {
> +      name = "vm-test-run-${config.name}";
>  
> -        requiredSystemFeatures = [ "kvm" "nixos-test" ];
> +      requiredSystemFeatures = [ "kvm" "nixos-test" ];
>  
> -        buildCommand = ''

Ugh, I should maybe get rid of those unrelated changes.
