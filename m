From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ly: 1.0.3 -> 1.1.0
Date: Sat, 07 Jun 2025 16:59:28 +0000
Message-ID: <414490.rc2133999407@nixpkgs.nixlore.dev>
In-Reply-To: <414490.patch.17260c31264e@nixpkgs.nixlore.dev>
References: <414490@nixpkgs.nixlore.dev> <414490.patch.17260c31264e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414490#discussion_r2133999407
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/ly/package.nix b/pkgs/by-name/ly/ly/package.nix
> @@ -1,29 +1,30 @@
> [...]
>  
>    nativeBuildInputs = [
>      makeBinaryWrapper
> -    zig_0_13.hook
> +    zig_0_14.hook
>    ];
>    buildInputs = [
>      libxcb

```suggestion
  buildInputs = lib.optional x11Support [
    libxcb
  ] ++
```

(please apply proper formatting)
