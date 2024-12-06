From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lima: 1.0.1 -> 1.0.2 and add version test
Date: Fri, 06 Dec 2024 03:10:26 +0000
Message-ID: <361378.rc1872510294@nixpkgs.nixlore.dev>
In-Reply-To: <361378.patch.f28ecbe89ad9@nixpkgs.nixlore.dev>
References: <361378@nixpkgs.nixlore.dev> <361378.patch.f28ecbe89ad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361378#discussion_r1872510294
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
> @@ -48,27 +53,33 @@ buildGoModule rec {
> [...]
>    doInstallCheck = true;
>    installCheckPhase = ''
>      USER=nix $out/bin/limactl validate templates/default.yaml
>    '';
> 
> -  passthru.updateScript = nix-update-script { };
> +  passthru = {
> +    tests.version = testers.testVersion { package = lima; };

Could you use `versionCheckHook` instead?
> It is also possible to use passthru.tests to test the version with [testVersion](https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion), but since that is pretty trivial and recommended thing to do, we recommend using [versionCheckHook](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook) for that, which has the following advantages over passthru.tests:

https://nixos.org/manual/nixpkgs/unstable/#var-passthru-tests-packages
