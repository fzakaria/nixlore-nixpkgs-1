From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] double-entry-generator: init at 2.7.1
Date: Thu, 10 Oct 2024 01:53:14 +0000
Message-ID: <347402.rc1794460635@nixpkgs.nixlore.dev>
In-Reply-To: <347402.rc1794333676@nixpkgs.nixlore.dev>
References: <347402@nixpkgs.nixlore.dev> <347402.rc1794333676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347402#discussion_r1794460635
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/double-entry-generator/package.nix b/pkgs/by-name/do/double-entry-generator/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-Xedva9oGteOnv3rP4Wo3sOHIPyuy2TYwkZV2BAuxY4M=";
> +
> +  postInstall = ''
> +    rm $out/bin/hack
> +  '';
> +

`/bin/sh` just works, but the upstream uses `/bin/bash`. Is `/bin/sh` in Nix build sandbox a link to bash?
