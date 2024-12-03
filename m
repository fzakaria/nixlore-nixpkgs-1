From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: `runPhase` returns status
Date: Tue, 03 Dec 2024 18:24:48 +0000
Message-ID: <330751.c2515290160@nixpkgs.nixlore.dev>
In-Reply-To: <330751@nixpkgs.nixlore.dev>
References: <330751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330751#issuecomment-2515290160
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you throw `NIX_DEBUG` in it gives a hint:
```diff
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -553,0 +554 @@ stdenv.mkDerivation (finalAttrs: {
+  NIX_DEBUG = "7";
```
```
$ nix build --no-link -f. -L systemdMinimal
...
systemd-minimal>  evaling implicit 'postConfigure' string hook
...
systemd-minimal> ++ return 0
systemd-minimal> ++ date +%s
systemd-minimal> + endTime=1733249932
systemd-minimal> + showPhaseFooter configurePhase 1733249919 1733249932
systemd-minimal> + local phase=configurePhase
systemd-minimal> + local startTime=1733249919
systemd-minimal> + local endTime=1733249932
systemd-minimal> + local delta=13
systemd-minimal> + ((  delta < 30  ))
systemd-minimal> + return
systemd-minimal> + '[' configurePhase = unpackPhase ']'
systemd-minimal> + return 1
systemd-minimal> + exitHandler
systemd-minimal> + exitCode=1
systemd-minimal> + set +e
systemd-minimal> + '[' -n '' ']'
systemd-minimal> + ((  1 != 0  ))
systemd-minimal> + runHook failureHook
systemd-minimal> + local hookName=failureHook
systemd-minimal> + shift
systemd-minimal> + local 'hooksSlice=failureHooks[@]'
systemd-minimal> + local hook
systemd-minimal> + for hook in "_callImplicitHook 0 $hookName" ${!hooksSlice+"${!hooksSlice}"}
systemd-minimal> + _logHook failureHook '_callImplicitHook 0 failureHook'
systemd-minimal> + [[ -z 2 ]]
systemd-minimal> + local hookKind=failureHook
systemd-minimal> + local 'hookExpr=_callImplicitHook 0 failureHook'
systemd-minimal> + shift 2
systemd-minimal> + declare -F '_callImplicitHook 0 failureHook'
systemd-minimal> + type -p '_callImplicitHook 0 failureHook'
systemd-minimal> + [[ _callImplicitHook 0 failureHook != \_\c\a\l\l\I\m\p\l\i\c\i\t\H\o\o\k* ]]
systemd-minimal> + _eval '_callImplicitHook 0 failureHook'
systemd-minimal> + declare -F '_callImplicitHook 0 failureHook'
systemd-minimal> + eval '_callImplicitHook 0 failureHook'
systemd-minimal> ++ _callImplicitHook 0 failureHook
systemd-minimal> ++ local def=0
systemd-minimal> ++ local hookName=failureHook
systemd-minimal> ++ declare -F failureHook
systemd-minimal> ++ type -p failureHook
systemd-minimal> ++ '[' -n '' ']'
systemd-minimal> ++ return 0
systemd-minimal> + return 0
systemd-minimal> + '[' -n '' ']'
systemd-minimal> + return 1
```
