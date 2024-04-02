From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `buildDotnetModule`: fix handling `executables` with an empty list
Date: Tue, 02 Apr 2024 15:09:56 +0000
Message-ID: <295844.rc1548082583@nixpkgs.nixlore.dev>
In-Reply-To: <295844.rc1547890449@nixpkgs.nixlore.dev>
References: <295844@nixpkgs.nixlore.dev> <295844.rc1547890449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295844#discussion_r1548082583
X-GitHub-Login: corngood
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

I just tested it like this:

```
$ nix-shell --expr 'with import ./. {}; stdenv.mkDerivation { name="foo"; a = null; b = []; c = [ "foo" ]; __structuredAttrs = true; }' --run 'declare -p a b c'
/tmp/nix-shell-67841-0/rc: line 30: declare: a: not found
declare -a b=()
declare -a c=([0]="foo")
$ nix-shell --expr 'with import ./. {}; stdenv.mkDerivation { name="foo"; a = null; b = []; c = [ "foo" ]; }' --run 'declare -p a b c'
/tmp/nix-shell-68373-0/rc: line 3: declare: a: not found
declare -x b=""
declare -x c="foo"
```

So in both cases, `[[ -v executables ]]` should be false for null, and true for both empty and non-empty lists.
