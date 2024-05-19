From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 19 May 2024 09:48:32 +0000
Message-ID: <290715.rc1605992943@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1605900188@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1605900188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1605992943
X-GitHub-Login: Scrumplex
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

This is in a `buildGoModule` derivation without support for function based attrs :(
