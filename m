From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tabby: 0.11.0 -> 0.14.0
Date: Tue, 08 Oct 2024 18:38:26 +0000
Message-ID: <334179.rc1792343378@nixpkgs.nixlore.dev>
In-Reply-To: <334179.patch.c6fda478ae7b@nixpkgs.nixlore.dev>
References: <334179@nixpkgs.nixlore.dev> <334179.patch.c6fda478ae7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334179#discussion_r1792343378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
> @@ -66,70 +71,71 @@ let
> [...]
> +  # TODO(ghthor): support linux aarch64
> +  buildTarget = if stdenv.isDarwin then "aarch64-apple-darwin" else "x86_64-unknown-linux-gnu";
>  
>  in
>  rustPlatform.buildRustPackage {
>    inherit pname version;
>    inherit featureDevice;
> +  inherit buildTarget;

```suggestion
  inherit pname version featureDevice buildTarget;
```
