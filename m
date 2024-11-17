From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minutor: init at 2.21.0
Date: Sun, 17 Nov 2024 13:17:03 +0000
Message-ID: <356699.rc1845462838@nixpkgs.nixlore.dev>
In-Reply-To: <356699.rc1845441359@nixpkgs.nixlore.dev>
References: <356699@nixpkgs.nixlore.dev> <356699.rc1845441359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356699#discussion_r1845462838
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minutor/package.nix b/pkgs/by-name/mi/minutor/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mrkite";
> +    repo = finalAttrs.pname;
> +    rev = "ref/tags/${finalAttrs.version}";
> +    sha256 = "0ldjnrk429ywf8cxdpjkam5k73s6fq7lvksandfn3xn7gl9np5rk";
> +  };
> +
> +  preConfigure = ''

Logically belongs into `configurePhase` since we set the installation location here (as the application lacks any sort of configure script, sadly). Having stuff that depends on `$out` in `patchPhase` doesn't make sense, e.g. just think about `srcOnly` which would then reference the store path of the resulting patched source.
