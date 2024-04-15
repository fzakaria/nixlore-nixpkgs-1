From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-secure-delete: init at 3.1.1
Date: Mon, 15 Apr 2024 16:05:30 +0000
Message-ID: <302269.rc1566034457@nixpkgs.nixlore.dev>
In-Reply-To: <302269.rc1565965868@nixpkgs.nixlore.dev>
References: <302269@nixpkgs.nixlore.dev> <302269.rc1565965868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302269#discussion_r1566034457
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thc-secure-delete/package.nix b/pkgs/by-name/th/thc-secure-delete/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    repo = "thc-secure-delete";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-hvWuxFkzhOSCplPtyjRtn36bIk6KdPBcpr3lAmiAyfE=";
> +  };
> +
> +  build-systems = [ pkg-config gcc ];
> +
> +  buildPhase = ''

And `--replace-fail` instead of `--replace` in case the `Makefile` changes and the substitution stops happening.
