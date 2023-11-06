From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-fzf-tab fails at startup
Date: Mon, 06 Nov 2023 23:27:06 +0000
Message-ID: <265955.c1797024215@nixpkgs.nixlore.dev>
In-Reply-To: <265955@nixpkgs.nixlore.dev>
References: <265955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265955#issuecomment-1797024215
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your zsh or something eles uses glibc 2.37, but fzf-tab is built with glibc 2.38.  On nixos-unstable `23.11.20231029.0cbe9f6`, it is fine. 

Do you use overlay or something else to mix unstable and stable application togather? In that case, you should override fzf-tab with your old stdenv.mkDerivation instead to ensure kernel and other applications use the same version of glibc.
