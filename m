From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `buildDotnetModule`: fix handling `executables` with an empty list
Date: Tue, 02 Apr 2024 17:03:39 +0000
Message-ID: <295844.rc1548255870@nixpkgs.nixlore.dev>
In-Reply-To: <295844.rc1547890449@nixpkgs.nixlore.dev>
References: <295844@nixpkgs.nixlore.dev> <295844.rc1547890449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295844#discussion_r1548255870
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

```
$ nix-shell --expr 'with import ./. {}; stdenv.mkDerivation { name="foo"; a = null; b = []; c = [ "foo" ]; }' --run 'declare -p a b c; if declare -p a &>/dev/null; then echo "a non-null"; else echo "a null"; fi; if declare -p b &>/dev/null; then echo "b non-null"; else echo "b null"; fi; if declare -p c &>/dev/null; then echo "c non-null"; else echo "c null"; fi'
/tmp/nix-shell-2079752-0/rc: line 3: declare: a: not found
declare -x b=""
declare -x c="foo"
a null
b non-null
c non-null

$ nix-shell --expr 'with import ./. {}; stdenv.mkDerivation { name="foo"; a = null; b = []; c = [ "foo" ]; __structuredAttrs = true; }' --run 'declare -p a b c; if declare -p a &>/dev/null; then echo "a non-null"; else echo "a null"; fi; if declare -p b &>/dev/null; then echo "b non-null"; else echo "b null"; fi; if declare -p c &>/dev/null; then echo "c non-null"; else echo "c null"; fi'
structuredAttrs is enabled
/tmp/nix-shell-2080895-0/rc: line 30: declare: a: not found
declare -a b=()
declare -a c=([0]="foo")
a null
b non-null
c non-null
```

Great, seems to work!
