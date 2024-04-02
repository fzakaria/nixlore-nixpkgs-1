From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `buildDotnetModule`: fix handling `executables` with an empty list
Date: Tue, 02 Apr 2024 15:02:45 +0000
Message-ID: <295844.rc1548070499@nixpkgs.nixlore.dev>
In-Reply-To: <295844.rc1547890449@nixpkgs.nixlore.dev>
References: <295844@nixpkgs.nixlore.dev> <295844.rc1547890449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295844#discussion_r1548070499
X-GitHub-Login: eclairevoyant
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

> Oh right, my bad, I misunderstood what this line did.

I can add a comment to make it clearer, it's non-intuitive.

> Could we just check `[[ -v executables ]]`? That should be false with `null`.

A lot of things are false with `null`, unfortunately most of them are also false with an empty array. I spent a fair amount of time trying to find a test that returns true for filled arrays and empty arrays, but false on null, and I landed on this.
