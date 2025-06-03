From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Tue, 03 Jun 2025 22:00:19 +0000
Message-ID: <412768.rc2125002875@nixpkgs.nixlore.dev>
In-Reply-To: <412768.rc2124717323@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev> <412768.rc2124717323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#discussion_r2125002875
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -709,7 +709,9 @@ let
>        );
>  
>      let
> -      envIsExportable = isAttrs env && !isDerivation env;
> +      mainProgram = env.mainProgram or meta.mainProgram or attrs.pname or null;

@emilazy I fully agree, in fact already I've already removed [or `attrs.pname`](https://github.com/bengsparks/nixpkgs/blob/24dc1ea8c3732ce14317935c823bbc5ac3d5e296/pkgs/stdenv/generic/make-derivation.nix#L719) and kept the reference to `pname` [in the hook](https://github.com/bengsparks/nixpkgs/blob/b5a503795141ad7f47c0a2a9d21d90841ea8762a/pkgs/by-name/ve/versionCheckHook/hook.sh#L45) 😄 Sorry for not pushing them, I've avoided doing so due to eval simply failing, but I look forward to pushing these updates soon.

`NIX_MAIN_PROGRAM` does indeed sound and read nicer. I'll add the warning with a similar message as in `lib.getExe`
