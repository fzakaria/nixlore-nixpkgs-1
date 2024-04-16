From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gonic: 0.15.2 -> 0.16.4
Date: Tue, 16 Apr 2024 20:50:12 +0000
Message-ID: <299762.rc1567927181@nixpkgs.nixlore.dev>
In-Reply-To: <299762.patch.0e78517af1ba@nixpkgs.nixlore.dev>
References: <299762@nixpkgs.nixlore.dev> <299762.patch.0e78517af1ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299762#discussion_r1567927181
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gonic/default.nix b/pkgs/servers/gonic/default.nix
> @@ -39,6 +39,14 @@ buildGoModule rec {
> [...]
> +  '' + ''
> +    for f in server/ctrlsubsonic/testdata/test*; do
> +      substituteInPlace \
> +        $f \
> +        --replace \
> +        '"audio/flac"' \
> +        '"audio/x-flac"'
> +    done

```suggestion
    substituteInPlace server/ctrlsubsonic/testdata/test* \
      --replace \
        '"audio/flac"' \
        '"audio/x-flac"'
```
