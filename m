From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: install the vim plugin
Date: Thu, 02 May 2024 10:04:32 +0000
Message-ID: <308348.rc1587378752@nixpkgs.nixlore.dev>
In-Reply-To: <308348.rc1586875573@nixpkgs.nixlore.dev>
References: <308348@nixpkgs.nixlore.dev> <308348.rc1586875573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308348#discussion_r1587378752
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
> @@ -133,6 +134,14 @@ stdenv.mkDerivation rec {
> [...]
>      wrapProgram $out/bin/notmuch-git --prefix PATH : $out/bin:${lib.getBin git}/bin
> +  '' + lib.optionalString withVim ''
> +    make -C vim DESTDIR="$out/share/vim-plugins/notmuch" prefix="" install
> +    mkdir -p $out/share/nvim
> +    ln -s $out/share/vim-plugins/notmuch $out/share/nvim/site
> +  '' + lib.optionalString (withVim && withRuby) ''
> +    cat >> $out/share/vim-plugins/notmuch/plugin/notmuch.vim << EOF
> +      let \$RUBYLIB=\$RUBYLIB . ":$out/${ruby.libPath}/${ruby.system}:${rubyPackages.mail}/lib/ruby/gems/${ruby.version.libDir}/gems/mail-${rubyPackages.mail.version}/lib"

Okay, I've changed the approach a bit to use `buildEnv`.
