From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bandwhich: add shell completions and man page, add `meta.changelog`
Date: Sat, 03 Feb 2024 20:42:23 +0000
Message-ID: <285103.rc1477124415@nixpkgs.nixlore.dev>
In-Reply-To: <285103.rc1472147748@nixpkgs.nixlore.dev>
References: <285103@nixpkgs.nixlore.dev> <285103.rc1472147748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285103#discussion_r1477124415
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bandwhich/default.nix b/pkgs/tools/networking/bandwhich/default.nix
> @@ -23,11 +23,25 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    export BANDWHICH_GEN_DIR=_shell-files
> +    mkdir -p $BANDWHICH_GEN_DIR
> +  '';
> +
> +  postInstall = ''
> +    installManPage $BANDWHICH_GEN_DIR/bandwhich.1
> +
> +    installShellCompletion $BANDWHICH_GEN_DIR/bandwhich.{bash,fish} \

@SuperSandro2000 and @figsoda are you fine with me marking this as resolved?
