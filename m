From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allmark: fix build
Date: Sat, 02 Nov 2024 22:36:49 +0000
Message-ID: <352579.rc1826865392@nixpkgs.nixlore.dev>
In-Reply-To: <352579.patch.b97216bee63b@nixpkgs.nixlore.dev>
References: <352579@nixpkgs.nixlore.dev> <352579.patch.b97216bee63b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352579#discussion_r1826865392
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/allmark/package.nix b/pkgs/by-name/al/allmark/package.nix
> @@ -15,11 +15,15 @@ buildGoModule rec {
> [...]
>    postPatch = ''
> -    go mod init github.com/andreaskoch/allmark
> +    rm -rf vendor
>    '';
>  
> -  vendorHash = null;
> +  patches = [
> +    ./0001-Add-go.mod-go.sum-remove-vendor.patch # Add go.mod, go.sum, remove vendor

```suggestion
    ./0001-Add-go.mod-go.sum.patch # Add go.mod, go.sum
```
The patch doesn't remove `vendor`
