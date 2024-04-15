From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-secure-delete: init at 3.1.1
Date: Mon, 15 Apr 2024 16:07:24 +0000
Message-ID: <302269.rc1566037313@nixpkgs.nixlore.dev>
In-Reply-To: <302269.rc1565965868@nixpkgs.nixlore.dev>
References: <302269@nixpkgs.nixlore.dev> <302269.rc1565965868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302269#discussion_r1566037313
X-GitHub-Login: dblsaiko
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

And if it doesn't support building with clang, do the same as @reckenrode said, but use gccStdenv instead of stdenv. You should not use stdenvNoCC here in any case.
