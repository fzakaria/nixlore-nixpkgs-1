From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 02 Jun 2025 15:44:31 +0000
Message-ID: <413255.rc2121552413@nixpkgs.nixlore.dev>
In-Reply-To: <413255.rc2121463259@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.rc2121463259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2121552413
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -11,19 +11,98 @@
> [...]
>    pname = "fex";
> -  version = "2505";
> +  # version = "2505";
> +  version = "5811914a784cc6fdfdc90242ab7f8ea6ff39ec38";
>  
>    src = fetchFromGitHub {
> -    owner = "FEX-Emu";
> +    owner = "neobrain";

It looks like quite a simple patch. Would it be possible to use `substituteInPlace` for that instead, like this? Or is there something else in that branch that is needed?

```
substituteInPlace ThunkLibs/GuestLibs/CMakeLists.txt \
  --replace-fail "--target=i686-linux-unknown" "--target=i686-linux-gnu"
```
