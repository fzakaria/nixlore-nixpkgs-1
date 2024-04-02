From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `buildDotnetModule`: fix handling `executables` with an empty list
Date: Tue, 02 Apr 2024 16:44:15 +0000
Message-ID: <295844.rc1548228810@nixpkgs.nixlore.dev>
In-Reply-To: <295844.rc1547890449@nixpkgs.nixlore.dev>
References: <295844@nixpkgs.nixlore.dev> <295844.rc1547890449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295844#discussion_r1548228810
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
> @@ -30,7 +30,7 @@ wrapDotnetProgram() {
>  dotnetFixupHook() {
>      echo "Executing dotnetFixupPhase"
>  
> -    if [ "${executables-}" ]; then
> +    if [[ "$(declare -p executables)" =~ "declare -a" ]]; then

I mean, we currently have very strict requirements on which values go on `executables`, so this should be safe, at least *for now*.

And it's a better option than breaking some builds (`__structuredAttrs`) for something I'm not sure is a common use case (empty executables).
