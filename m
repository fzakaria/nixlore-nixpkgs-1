From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sat, 18 May 2024 21:36:25 +0000
Message-ID: <290715.rc1605900188@nixpkgs.nixlore.dev>
In-Reply-To: <290715.patch.3b2e68d242a9@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.patch.3b2e68d242a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1605900188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
> @@ -121,8 +69,10 @@ buildGoModule {
>  
>    vendorHash = "sha256-d4AeQEAtPqMDe5a5aKhCe3i3pDXAMZJkJXxfcAFTx7A=";
>  
> +  inherit frontend;
> +
>    prePatch = ''
> -    cp -r ${frontend} frontend/dist
> +    cp -r $frontend frontend/dist

Relying on bash here is not that nice. We should probably use finalAttrs if overrides are important.
