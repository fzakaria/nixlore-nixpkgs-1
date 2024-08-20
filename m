From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-bin: Fix completion generation
Date: Tue, 20 Aug 2024 09:48:56 +0000
Message-ID: <331782.rc1723030345@nixpkgs.nixlore.dev>
In-Reply-To: <331782.rc1713045800@nixpkgs.nixlore.dev>
References: <331782@nixpkgs.nixlore.dev> <331782.rc1713045800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331782#discussion_r1723030345
X-GitHub-Login: YorikSar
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

@SuperSandro2000 `runHook` first runs implicit hook, then explicit ones, so `postFixup` will be called before autoPatchelfHook's explicit `autoPatchelfPostFixup` hook. I've added another explicit postFixupHook from installPhase. I hope that keeps abstractions somewhat solid. I don't like the idea of relying on `distPhase` not doing anything useful and running the last in the list.
