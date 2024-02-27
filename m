From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] adr-tools: init
Date: Tue, 27 Feb 2024 16:38:00 +0000
Message-ID: <287479.rc1504587413@nixpkgs.nixlore.dev>
In-Reply-To: <287479.patch.ae6f51f10c97@nixpkgs.nixlore.dev>
References: <287479@nixpkgs.nixlore.dev> <287479.patch.ae6f51f10c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287479#discussion_r1504587413
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adr-tools/package.nix b/pkgs/by-name/ad/adr-tools/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    hash = "sha256-lJDzGkV8JTxBEzE+1jUu/L+PkklwowmghIiDO5wyXXw=";
> +  };
> +
> +  sourceRoot = "${pname}-${version}/src";
> +
> +  postInstall = ''
> +    mkdir -p $out/
> +    cp -r ./* $out/

Pretty sure that binary files should go to bin
```suggestion
    mkdir -p $out/bin
    cp -r ./* $out/bin
```
