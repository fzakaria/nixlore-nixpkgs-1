From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gosmee: init at 0.21.0
Date: Tue, 21 May 2024 11:10:24 +0000
Message-ID: <284789.rc1608138764@nixpkgs.nixlore.dev>
In-Reply-To: <284789.rc1605794949@nixpkgs.nixlore.dev>
References: <284789@nixpkgs.nixlore.dev> <284789.rc1605794949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284789#discussion_r1608138764
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gosmee/package.nix b/pkgs/by-name/go/gosmee/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "sha256-VNBz6roula/YlsYMM1kjQT3TLuQ86/MESzNNkEf/92M=";
> +  };
> +  vendorHash = null;
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postPatch = ''
> +    printf ${version} > $sourceRoot/gosmee/templates/version

in `postPatch`, `PWD` already points to `/build/source` and `sourceRoot` points to `source`, so it fails anyway.
