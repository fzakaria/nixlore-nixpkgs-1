From: "quinneden" <quinneden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrun-efi: init at 1.15.1, krunkit: init at 1.0.0 (Supersedes #416870)
Date: Fri, 29 Aug 2025 21:56:58 +0000
Message-ID: <417062.rc2311393561@nixpkgs.nixlore.dev>
In-Reply-To: <417062.rc2304692444@nixpkgs.nixlore.dev>
References: <417062@nixpkgs.nixlore.dev> <417062.rc2304692444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417062#discussion_r2311393561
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

> duplicate as in add a separate derivation for virglrenderer in this pull request

if this is the case, should it be in `pkgs/by-name/vi/virglrenderer` or somewhere within the existing directories in this PR?
