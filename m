From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cert-viewer: install manual page
Date: Wed, 24 Apr 2024 18:14:30 +0000
Message-ID: <306249.rc1578324870@nixpkgs.nixlore.dev>
In-Reply-To: <306249.patch.97faa99d9df7@nixpkgs.nixlore.dev>
References: <306249@nixpkgs.nixlore.dev> <306249.patch.97faa99d9df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306249#discussion_r1578324870
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cert-viewer/package.nix b/pkgs/by-name/ce/cert-viewer/package.nix
> @@ -16,6 +17,15 @@ buildGoModule rec {
> [...]
>    vendorHash = "sha256-jNT04bYH5L/Zcfvel673zr2UJLayCO443tvBGZjrBZk=";
>  
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  postInstall = ''
> +    $out/bin/cert-viewer --help-man > cert-viewer.1

To support cross-compilation, perhaps we can use the build time cert-viewer to emit the man page?
