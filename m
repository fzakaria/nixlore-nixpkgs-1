From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: install the vim plugin
Date: Fri, 03 May 2024 08:27:32 +0000
Message-ID: <308348.rc1588901744@nixpkgs.nixlore.dev>
In-Reply-To: <308348.rc1587418608@nixpkgs.nixlore.dev>
References: <308348@nixpkgs.nixlore.dev> <308348.rc1587418608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308348#discussion_r1588901744
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
> @@ -133,7 +133,28 @@ stdenv.mkDerivation rec {
> [...]
>      wrapProgram $out/bin/notmuch-git --prefix PATH : $out/bin:${lib.getBin git}/bin
> -  '';
> +  '' + lib.optionalString withVim ''
> +    make -C vim DESTDIR="$out/share/vim-plugins/notmuch" prefix="" install
> +    mkdir -p $out/share/nvim
> +    ln -s $out/share/vim-plugins/notmuch $out/share/nvim/site
> +  '' + lib.optionalString (withVim && withRuby) (let
> +    gemEnv = buildEnv {

But @RyanGibb you didn't define `gemEnv` in `passthru`, and then used `finalAttrs.passthru`...
