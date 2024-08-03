From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-bin: Fix completion generation
Date: Sat, 03 Aug 2024 15:16:01 +0000
Message-ID: <331782.rc1702804872@nixpkgs.nixlore.dev>
In-Reply-To: <331782.rc1702804733@nixpkgs.nixlore.dev>
References: <331782@nixpkgs.nixlore.dev> <331782.rc1702804733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331782#discussion_r1702804872
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/lima/bin.nix b/pkgs/applications/virtualization/lima/bin.nix
> @@ -55,6 +55,8 @@ stdenvNoCC.mkDerivation {
>      mkdir -p $out
>      cp -r bin share $out
>      chmod +x $out/bin/limactl
> +    # patch limactl here separately to generate completion with it
> +    autoPatchelf -- $out/bin/limactl

Remove this again because if you move the installShellCompletion to the fixup Phase, then manual patching is not necessary anymore.
