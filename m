From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-fzf-tab: Fix build on darwin
Date: Wed, 29 Nov 2023 00:59:19 +0000
Message-ID: <270631.rc1408592059@nixpkgs.nixlore.dev>
In-Reply-To: <270631.rc1408585829@nixpkgs.nixlore.dev>
References: <270631@nixpkgs.nixlore.dev> <270631.rc1408585829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270631#discussion_r1408592059
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-fzf-tab/default.nix b/pkgs/shells/zsh/zsh-fzf-tab/default.nix
> @@ -33,6 +33,7 @@ in stdenv.mkDerivation rec {
>       cp -r lib ${INSTALL_PATH}/lib
>       install -D fzf-tab.zsh ${INSTALL_PATH}/fzf-tab.zsh
>       install -D fzf-tab.plugin.zsh ${INSTALL_PATH}/fzf-tab.plugin.zsh
> +  '' + lib.optionalString (!stdenv.isDarwin) ''

I agree. If macos doesn't have the so file, which dynamic lib does it use? Does your fzf-tab work with the built lib?
