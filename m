From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-bin: Fix completion generation
Date: Sun, 11 Aug 2024 19:39:26 +0000
Message-ID: <331782.rc1713045800@nixpkgs.nixlore.dev>
In-Reply-To: <331782.patch.a58bfa1150d1@nixpkgs.nixlore.dev>
References: <331782@nixpkgs.nixlore.dev> <331782.patch.a58bfa1150d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331782#discussion_r1713045800
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/lima/bin.nix b/pkgs/applications/virtualization/lima/bin.nix
> @@ -57,11 +57,18 @@ stdenvNoCC.mkDerivation {
>      chmod +x $out/bin/limactl
>      wrapProgram $out/bin/limactl \
>        --prefix PATH : ${lib.makeBinPath [ qemu ]}
> +    runHook postInstall
> +  '';
> +
> +  fixupPhase = ''

This is broken. `fixupPhase` does [quite a lot of stuff](https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/fixup-phase.md) and when they override it like that, it will no longer happen. If it really needs to go to `fixupPhase`, it should be put it in `postFixup` hook.
