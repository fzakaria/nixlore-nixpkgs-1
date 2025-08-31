From: "quinneden" <quinneden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrun-efi: init at 1.15.1, krunkit: init at 1.0.0 (Supersedes #416870)
Date: Sun, 31 Aug 2025 01:12:43 +0000
Message-ID: <417062.rc2312167267@nixpkgs.nixlore.dev>
In-Reply-To: <417062.rc2304692444@nixpkgs.nixlore.dev>
References: <417062@nixpkgs.nixlore.dev> <417062.rc2304692444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417062#discussion_r2312167267
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkrun-efi/package.nix b/pkgs/by-name/li/libkrun-efi/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    rustPlatform.cargoSetupHook
> +  ];
> +
> +  buildInputs = [
> +    libepoxy
> +    rutabaga_gfx
> +    (virglrenderer.overrideAttrs (
> +      finalAttrs: _: {

I've added an inline derivation for `virglrenderer` in `libkrun-efi/package.nix`. I also changed the name of `passthru.tests.withGpu` to `withoutGpu` for both `libkrun-efi` and `krunkit`, since we changed the default to `withGpu ? true`.
