From: "myclevorname" <myclevorname@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add x32 subarchitecture for x86_64-linux
Date: Sun, 21 Jul 2024 16:02:52 +0000
Message-ID: <328767.rc1685769587@nixpkgs.nixlore.dev>
In-Reply-To: <328767.rc1685645770@nixpkgs.nixlore.dev>
References: <328767@nixpkgs.nixlore.dev> <328767.rc1685645770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328767#discussion_r1685769587
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/misc.nix b/nixos/modules/security/misc.nix
> @@ -136,5 +147,9 @@ with lib;
>      (mkIf (config.security.virtualisation.flushL1DataCache != null) {
>        boot.kernelParams = [ "kvm-intel.vmentry_l1d_flush=${config.security.virtualisation.flushL1DataCache}" ];
>      })
> +
> +    (mkIf (!config.security.enableX32Abi) {
> +      boot.kernelParams = [ "syscall.x32=n" ];

Aww. Since that parameter is not upstream, I will close this PR.
