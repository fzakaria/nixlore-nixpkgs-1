From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnsprcy : 0.2.0 -> 0.3.2
Date: Thu, 03 Apr 2025 09:35:25 +0000
Message-ID: <395109.rc2026594092@nixpkgs.nixlore.dev>
In-Reply-To: <395109.patch.2d41bd05c2b7@nixpkgs.nixlore.dev>
References: <395109@nixpkgs.nixlore.dev> <395109.patch.2d41bd05c2b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395109#discussion_r2026594092
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cnsprcy/package.nix b/pkgs/by-name/cn/cnsprcy/package.nix
> @@ -5,30 +5,42 @@
>    sqlite,
>  }:
>  
> -rustPlatform.buildRustPackage {
> -  pname = "cnsprcy";
> -  version = "0.2.0";
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "cnspr";

Just noticed this. We don't want to change the name of the package, yet.

After you make the change, you can run `git commit --all --amend` and it will be commit to the previous commit which is `cnsprcy: 0.2.0 -> 0.3.2`, then you can just push

```suggestion
  pname = "cnsprcy";
```
