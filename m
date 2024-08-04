From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_treewide:_skip_generating_shell_completions_usi?= =?utf-8?q?ng_$out/bin/=E2=80=A6_when_cross_compiling?=
Date: Sun, 04 Aug 2024 02:01:23 +0000
Message-ID: <326243.rc1702962280@nixpkgs.nixlore.dev>
In-Reply-To: <326243.rc1702865285@nixpkgs.nixlore.dev>
References: <326243@nixpkgs.nixlore.dev> <326243.rc1702865285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326243#discussion_r1702962280
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
> @@ -33,7 +33,7 @@ rustPlatform.buildRustPackage rec {
>      export HOME=$TMPDIR
>    '';
>  
> -  postInstall = ''
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

Nice catch. Fixed.

Also rebased on master, and additionally had to fix the formatting of maa-cli now to get a green CI…
