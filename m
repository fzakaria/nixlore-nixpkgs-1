From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-bin: Fix completion generation
Date: Tue, 20 Aug 2024 09:27:56 +0000
Message-ID: <331782.rc1722997774@nixpkgs.nixlore.dev>
In-Reply-To: <331782.rc1713045800@nixpkgs.nixlore.dev>
References: <331782@nixpkgs.nixlore.dev> <331782.rc1713045800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331782#discussion_r1722997774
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

@SuperSandro2000 No, postFixup does not work.

EDIT: ~~Wow, both `distPhase` and `postDist` work~~. This made the build work and I assumed it worked. However, no completions file were generated in result/share. So I think that these phases are not executed at all. So this does not solve the problem.

I have never heard about this phase? What does it do and when is it run?
