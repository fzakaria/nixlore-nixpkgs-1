From: "sedbytes" <sedbytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bombsquad: init at 1.7.34
Date: Wed, 08 May 2024 13:15:29 +0000
Message-ID: <309886.rc1594015669@nixpkgs.nixlore.dev>
In-Reply-To: <309886.rc1593911042@nixpkgs.nixlore.dev>
References: <309886@nixpkgs.nixlore.dev> <309886.rc1593911042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309886#discussion_r1594015669
X-GitHub-Login: sedbytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "bombsquad";
> +  version = "1.7.34";
> +  sourceRoot = ".";
> +  src = fetchurl {
> +    url = "https://files.ballistica.net/bombsquad/builds/${archive.name}_${finalAttrs.version}.tar.gz";
> +    sha1 = archive.sha1;

Oh yes, that makes sense. I've used `nix hash file ~/Downloads/BombSquad_Linux_Arm64_1.7.34.tar.gz` to compute the hashes and put them in the derivation.
