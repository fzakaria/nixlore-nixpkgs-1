From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qmmp: 2.1.8 -> 2.2.5, move to by-name
Date: Mon, 05 May 2025 08:36:58 +0000
Message-ID: <397854.rc2073052882@nixpkgs.nixlore.dev>
In-Reply-To: <397854.patch.29cbd49b11bb@nixpkgs.nixlore.dev>
References: <397854@nixpkgs.nixlore.dev> <397854.patch.29cbd49b11bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397854#discussion_r2073052882
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmmp/package.nix b/pkgs/by-name/qm/qmmp/package.nix
> @@ -97,7 +95,9 @@ stdenv.mkDerivation rec {
>      game-music-emu
>      libarchive
>      opusfile
> -    soxr
> +    (soxr.overrideAttrs (oldAttrs: {
> +      outputs = [ "out" ];
> +    }))

You can rebase on master now and remove this hunk. (soxr has now fixed the include directory in its pkg-config file.)
