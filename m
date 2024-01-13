From: "jwr-42" <jwr-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: abcde - IO::Socket::SSL 2.009+ required for TLS support
Date: Sat, 13 Jan 2024 23:11:09 +0000
Message-ID: <274702.c1890790717@nixpkgs.nixlore.dev>
In-Reply-To: <274702@nixpkgs.nixlore.dev>
References: <274702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274702#issuecomment-1890790717
X-GitHub-Login: jwr-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it's the best workaround, but I'm using the following line in my system flake until the PR is merged:

`my_abcde = pkgs.abcde.overrideAttrs (oldAttrs: { buildInputs = oldAttrs.buildInputs ++ [ pkgs.perlPackages.IOSocketSSL ]; });`
