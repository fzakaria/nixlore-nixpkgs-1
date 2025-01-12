From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 12 Jan 2025 20:13:42 +0000
Message-ID: <369283.rc1912528357@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.5e43ed5495ea@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.5e43ed5495ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1912528357
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  cleanAttrs = lib.flip lib.removeAttrs [ "typstDeps" ];
> +in
> +stdenvNoCC.mkDerivation (
> +  (cleanAttrs attrs)
> +  // (with attrs; {
> +    name = "typst-package-${pname}-${version}";
> +
> +    buildInputs = buildInputs ++ [ pkgs.yq-go ];

`yq-go` is being executed, so this goes to `nativeBuildInputs`.
