From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 13:18:05 +0000
Message-ID: <296581.rc1527507127@nixpkgs.nixlore.dev>
In-Reply-To: <296581.patch.111c50f7b0bd@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.patch.111c50f7b0bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527507127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -84,9 +85,9 @@ stdenv.mkDerivation rec {
> [...]
>    separateDebugInfo = true;
>  
> -  nativeBuildInputs = [
> -    # autoreconfHook is due to patch, normally only needed for cygwin
> -    autoreconfHook
> +  # autoreconfHook is due to patch, normally only needed for cygwin
> +  nativeBuildInputs = optionals withAutoreconf [ autoreconfHook ]
> +  ++ [

It would be easier to just keep this on all platforms
