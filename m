From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `buildDotnetModule`: fix handling `executables` with an empty list
Date: Tue, 02 Apr 2024 17:05:35 +0000
Message-ID: <295844.rc1548258526@nixpkgs.nixlore.dev>
In-Reply-To: <295844.rc1547890449@nixpkgs.nixlore.dev>
References: <295844@nixpkgs.nixlore.dev> <295844.rc1547890449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295844#discussion_r1548258526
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

The issue is that `__structuredAttrs` is what broke the tests and another 2 packages (and who know how many things outside of `nixpkgs`), a few things need to be adapted for us to switch to it.

I think the reasonable path to go here is use `[ -v` (or whichever other method that works without `__structuredAttrs`) and then we start work on switching to `__structuredAttrs` later on, otherwise this PR will become huge because of unrelated changes to the original issue.
