From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `inputDerivation` should drop `outputHash` and friends
Date: Mon, 15 Apr 2024 07:35:14 +0000
Message-ID: <304209.c2055882067@nixpkgs.nixlore.dev>
In-Reply-To: <304209@nixpkgs.nixlore.dev>
References: <304209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304209#issuecomment-2055882067
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wild guess of implementation: just `builtins.removeAttrs ["outputHashType" "outputHash" "outputHashAlgo" "outputHashes" ]` on this line right? https://github.com/nixos/nixpkgs/blob/05f4b7b46d64f2f0b40cf0783a356e2efb47970a/pkgs/stdenv/generic/make-derivation.nix#L587
