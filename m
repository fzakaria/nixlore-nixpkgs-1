From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove top level `with` in `pkgs/build-support/cc-wrapper/default.nix`
Date: Tue, 12 Mar 2024 09:24:55 +0000
Message-ID: <295213.rc1521126928@nixpkgs.nixlore.dev>
In-Reply-To: <295213.rc1520967350@nixpkgs.nixlore.dev>
References: <295213@nixpkgs.nixlore.dev> <295213.rc1520967350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295213#discussion_r1521126928
X-GitHub-Login: fricklerhandwerk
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

I'm not sure what the exact problem statement is, therefore I suggested you write this down as an issue. If it's lack of clarity in reference documentation or code styling convention, it's a Nixpkgs documentation issue. Anything else would probably be a Nixpkgs issue.
