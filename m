From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-secure-delete: init at 3.1.1
Date: Mon, 15 Apr 2024 16:03:20 +0000
Message-ID: <302269.rc1566030960@nixpkgs.nixlore.dev>
In-Reply-To: <302269.rc1565965868@nixpkgs.nixlore.dev>
References: <302269@nixpkgs.nixlore.dev> <302269.rc1565965868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302269#discussion_r1566030960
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

If upstream supports building with clang, it should probably be substituting `$(CC)` for GCC instead of using the path to GCC. Also, substituting a dependency directly into the build phase probably breaks cross-compilation and definitely prevents `overrideSDK` from working should it be needed in the future.
