From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxpaint: 0.9.28 -> 0.9.31, refactor
Date: Thu, 04 Jan 2024 20:17:03 +0000
Message-ID: <278761.rc1442212236@nixpkgs.nixlore.dev>
In-Reply-To: <278761.patch.a10aa50fc6cf@nixpkgs.nixlore.dev>
References: <278761@nixpkgs.nixlore.dev> <278761.patch.a10aa50fc6cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278761#discussion_r1442212236
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tuxpaint/default.nix b/pkgs/games/tuxpaint/default.nix
> @@ -1,37 +1,92 @@
> [...]
> +  ];
> +
> +  hardeningDisable = [ "format" ];
> +
> +  makeFlags = [
> +    "CC=${stdenv.cc.targetPrefix}cc"
> +    "COMPLETIONDIR=$(out)/share/bash-completion/completions"
> +    "GPERF=${gperf}/bin/gperf"

`lib.getExe` maybe?
