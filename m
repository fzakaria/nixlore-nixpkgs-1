From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-bin: Fix completion generation
Date: Tue, 20 Aug 2024 08:30:26 +0000
Message-ID: <331782.rc1722910684@nixpkgs.nixlore.dev>
In-Reply-To: <331782.rc1713045800@nixpkgs.nixlore.dev>
References: <331782@nixpkgs.nixlore.dev> <331782.rc1713045800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331782#discussion_r1722910684
X-GitHub-Login: tricktron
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

@jtojnar This does not work unfortunately because the postFixup runs before the binary patching. Anyway I think I found a way to manually patch this.
