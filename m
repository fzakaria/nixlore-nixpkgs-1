From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouseless: init at 0.2.0
Date: Sun, 30 Mar 2025 00:58:07 +0000
Message-ID: <393066.rc2020040122@nixpkgs.nixlore.dev>
In-Reply-To: <393066.patch.961233f91f5e@nixpkgs.nixlore.dev>
References: <393066@nixpkgs.nixlore.dev> <393066.patch.961233f91f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393066#discussion_r2020040122
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mouseless/package.nix b/pkgs/by-name/mo/mouseless/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  inherit version;
> +
> +  vendorHash = "sha256-2q7L9BVcAaT4h/vUcNjVc5nOAFnb4J3WabcEGxI+hsA=";
> +
> +  src = fetchFromGitHub {
> +    owner = "jbensmann";
> +    repo = "mouseless";
> +    tag = "v${version}";

Generally the preferred way to do this is with finalAttrs (see #315337), but you welcome to keep it as is if that's what you prefer.
```suggestion
buildGoModule (finalAttrs: {
  pname = "mouseless";
  version = "0.2.0";
  
  vendorHash = "sha256-2q7L9BVcAaT4h/vUcNjVc5nOAFnb4J3WabcEGxI+hsA=";

  src = fetchFromGitHub {
    owner = "jbensmann";
    repo = "mouseless";
    tag = "v${finalAttrs.version}";
```
