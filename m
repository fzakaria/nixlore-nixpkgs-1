From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] advcpmv: new package
Date: Sun, 31 Dec 2023 15:19:25 +0000
Message-ID: <272535.rc1438897987@nixpkgs.nixlore.dev>
In-Reply-To: <272535.patch.4fb8db4b03e4@nixpkgs.nixlore.dev>
References: <272535@nixpkgs.nixlore.dev> <272535.patch.4fb8db4b03e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272535#discussion_r1438897987
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/advcpmv/package.nix b/pkgs/by-name/ad/advcpmv/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      rev = "a1f8b505e691737db2f7f2b96275802c45f65c59";
> +      hash = "sha256-IHfMu6PyGRPc87J/hbxMUdosmLq13K0oWa5fPLWKOvo=";
> +    };
> +    patch-file = advcpmv-data.src + "/advcpmv-${advcpmv-data.version}.patch";
> +  };
> +  coreutilsNoSingleBinary = coreutils.override { singleBinary = false; };
> +in
> +assert (advcpmv-data.coreutils-version == coreutils.version);

Add spaces around this assert, easier to read
