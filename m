From: "felixscheinost" <felixscheinost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: add `hostPkgs`
Date: Fri, 01 Nov 2024 18:29:30 +0000
Message-ID: <352946.rc1826163236@nixpkgs.nixlore.dev>
In-Reply-To: <352946.patch.5b461936e961@nixpkgs.nixlore.dev>
References: <352946@nixpkgs.nixlore.dev> <352946.patch.5b461936e961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352946#discussion_r1826163236
X-GitHub-Login: felixscheinost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -334,8 +343,9 @@ rec {
> [...]
>  
>    runInLinuxVM = drv: lib.overrideDerivation drv ({ memSize ? 512, QEMU_OPTS ? "", args, builder, ... }: {
> -    requiredSystemFeatures = [ "kvm" ];
> -    builder = "${bash}/bin/sh";
> +    system = hostPkgs.system;
> +    requiredSystemFeatures = if !hostPkgs.stdenv.isDarwin then [ "kvm" ] else [];
> +    builder = "${hostPkgs.bash}/bin/sh";
>      args = ["-e" (vmRunCommand qemuCommandLinux)];

Changing `system` here is a hack. This would probably go away when using `pkgsCross` properly which currently doesn't work due to `qemu_kvm` (see error in PR).
