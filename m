From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: log build hooks as they run
Date: Tue, 27 Feb 2024 02:49:47 +0000
Message-ID: <290081.rc1503566395@nixpkgs.nixlore.dev>
In-Reply-To: <290081.rc1503506459@nixpkgs.nixlore.dev>
References: <290081@nixpkgs.nixlore.dev> <290081.rc1503506459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290081#discussion_r1503566395
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -100,10 +138,13 @@ _callImplicitHook() {
> [...]
>      if declare -F "$hookName" > /dev/null; then
> +        echo "calling implicit '$hookName' function hook"
>          "$hookName"
>      elif type -p "$hookName" > /dev/null; then
> +        echo "sourcing implicit '$hookName' script hook"
>          source "$hookName"
>      elif [ -n "${!hookName:-}" ]; then
> +        echo "evaling implicit '$hookName' string hook"

Actually this part doesn't splat out the hook string — since implicit hooks are for specifying "one-off" hooks right in a derivation, they're going to be specified by the derivation being built itself. Those often *are* multiline, but since they're also by far the most obvious hooks, I went with just logging the name. So something like

```nix
preConfigure = ''
  some foo commands
'';

```

Gets logged as `evaling implicit 'preConfigure' hook` without printing the text itself. If you have something better I'm absolutely all ears 🙂
