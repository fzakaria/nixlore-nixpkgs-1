From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove top level `with` in `pkgs/build-support/cc-wrapper/default.nix`
Date: Tue, 12 Mar 2024 07:43:36 +0000
Message-ID: <295213.rc1520987258@nixpkgs.nixlore.dev>
In-Reply-To: <295213.rc1520967350@nixpkgs.nixlore.dev>
References: <295213@nixpkgs.nixlore.dev> <295213.rc1520967350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295213#discussion_r1520987258
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -407,9 +424,9 @@ stdenv.mkDerivation {
> [...]
>    setupHooks = [
>      ../setup-hooks/role.bash
> -  ] ++ lib.optional (cc.langC or true) ./setup-hook.sh
> -    ++ lib.optional (cc.langFortran or false) ./fortran-hook.sh
> -    ++ lib.optional (targetPlatform.isWindows) (stdenv.mkDerivation {
> +  ] ++ optional (cc.langC or true) ./setup-hook.sh
> +    ++ optional (cc.langFortran or false) ./fortran-hook.sh
> +    ++ optional (targetPlatform.isWindows) (stdenv.mkDerivation {

I approved while commenting because the suggestion I'm making here is not in the scope of the PR.

But yeah, I can add a documentation issue, where do you want me to do that?
