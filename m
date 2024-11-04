From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] taisei: 1.3.2 -> 1.4.2; modernize; add myself as maintainer
Date: Mon, 04 Nov 2024 21:31:23 +0000
Message-ID: <353696.rc1828417072@nixpkgs.nixlore.dev>
In-Reply-To: <353696.patch.23fd859f452b@nixpkgs.nixlore.dev>
References: <353696@nixpkgs.nixlore.dev> <353696.patch.23fd859f452b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353696#discussion_r1828417072
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    libwebp
> +    libzip
> +    zlib
> +    zstd
> +    opusfile
> +    openssl
> +    gamemode
> +    shaderc

```suggestion
```
`shaderc` should go into `nativeBuildInputs`

by setting `strictDeps = true`, nixpkgs will only add binaries to the `PATH` from `nativeBuildInputs`, which would have revealed this issue.
It is recommended to set it to true by default in most cases.
