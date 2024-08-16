From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia-container-toolkit: only mount existing paths in the host
Date: Fri, 16 Aug 2024 22:40:17 +0000
Message-ID: <319772.rc1720424509@nixpkgs.nixlore.dev>
In-Reply-To: <319772.patch.2b883410d4a3@nixpkgs.nixlore.dev>
References: <319772@nixpkgs.nixlore.dev> <319772.patch.2b883410d4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319772#discussion_r1720424509
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
> @@ -32,6 +35,18 @@ function cdiGenerate {
>      --nvidia-ctk-path ${lib.getExe' nvidia-container-toolkit "nvidia-ctk"}
>  }
>  
> -cdiGenerate | \
> -  ${lib.concatStringsSep " | " allJqMounts} > $RUNTIME_DIRECTORY/nvidia-container-toolkit.json
> +function additionalMount {

Well one comment is that this could be rewritten with `pythonMinimal` or a similar language that doesn't try so much to make this painful (you could remove concatMapStringsSep and just export a json for the script)
