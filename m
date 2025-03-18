From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ynetd.hardened: add pow-solver binary
Date: Tue, 18 Mar 2025 12:46:56 +0000
Message-ID: <390843.rc2000971098@nixpkgs.nixlore.dev>
In-Reply-To: <390843.patch.3bd9ca0e3bce@nixpkgs.nixlore.dev>
References: <390843@nixpkgs.nixlore.dev> <390843.patch.3bd9ca0e3bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390843#discussion_r2000971098
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yn/ynetd/hardened.nix b/pkgs/by-name/yn/ynetd/hardened.nix
> @@ -12,9 +13,16 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-hUEZZEulmaV3KfKOqE1wl7y4SRUn2/HoOjVDabk5+YA=";
>    };
>  
> +  buildInputs = [ pkgs.openssl ];
> +
> +  buildPhase = ''
> +    make ynetd pow-solver
> +  '';

```suggestion
  makeFlags = [ "ynetd" "pow-solver" ];
```
