From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `buildDotnetModule`: fix handling `executables` with an empty list
Date: Tue, 02 Apr 2024 15:35:20 +0000
Message-ID: <295844.rc1548122916@nixpkgs.nixlore.dev>
In-Reply-To: <295844.rc1547890449@nixpkgs.nixlore.dev>
References: <295844@nixpkgs.nixlore.dev> <295844.rc1547890449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295844#discussion_r1548122916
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

Oh, I thought you were suggesting to use `[[ -v` but still keep `__structuredAttrs = true;`. This only works with `__structuredAttrs = false`, but maybe that's acceptable?

```
$ nix-shell --expr 'with import ./. {}; stdenv.mkDerivation { name="foo"; a = null; b = []; c = [ "foo" ]; }' --run 'declare -p a b c; [[ -v a ]] && echo "a non-null" || echo "a null"; [[ -v b ]] && echo "b non-null" || echo "b null"; [[ -v c ]] && echo "c non-null" || echo "c null"'
/tmp/nix-shell-1418109-0/rc: line 3: declare: a: not found
declare -x b=""
declare -x c="foo"
a null
b non-null
c non-null

$ nix-shell --expr 'with import ./. {}; stdenv.mkDerivation { name="foo"; a = null; b = []; c = [ "foo" ]; __structuredAttrs = true; }' --run 'declare -p a b c; [[ -v a ]] && echo "a non-null" || echo "a null"; [[ -v b ]] && echo "b non-null" || echo "b null"; [[ -v c ]] && echo "c non-null" || echo "c null"'
structuredAttrs is enabled
/tmp/nix-shell-1427918-0/rc: line 30: declare: a: not found
declare -a b=()
declare -a c=([0]="foo")
a null
b null
c non-null
```
