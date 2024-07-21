From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiout: add output{static,include}
Date: Sun, 21 Jul 2024 11:32:38 +0000
Message-ID: <328888.rc1685717364@nixpkgs.nixlore.dev>
In-Reply-To: <328888.patch.bafc42f81cd7@nixpkgs.nixlore.dev>
References: <328888@nixpkgs.nixlore.dev> <328888.patch.bafc42f81cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328888#discussion_r1685717364
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
> @@ -192,9 +193,9 @@ _multioutPropagateDev() {
>          propagaterOutput="$outputFirst"
>      fi
>  
> -    # Default value: propagate binaries, includes and libraries
> +    # Default value: propagate includes and libraries
>      if [ -z "${propagatedBuildOutputs+1}" ]; then
> -        local po_dirty="$outputBin $outputInclude $outputLib"
> +        local po_dirty="$outputInclude $outputLib"

No idea how much this is going to break, but we shouldn't really have been doing that anyway. If mkDerivation doesn't reset nativeBuildInputs to select `.dev` this might even work as is
