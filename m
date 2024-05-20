From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgbrd-grabber: 7.10.0 -> 7.12.2
Date: Mon, 20 May 2024 22:49:39 +0000
Message-ID: <312447.rc1607369048@nixpkgs.nixlore.dev>
In-Reply-To: <312447.patch.31c78cbfe6e2@nixpkgs.nixlore.dev>
References: <312447@nixpkgs.nixlore.dev> <312447.patch.31c78cbfe6e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312447#discussion_r1607369048
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imgbrd-grabber/package.nix b/pkgs/by-name/im/imgbrd-grabber/package.nix
> @@ -1,77 +1,72 @@
> [...]
> +    patchShebangs ../scripts/package.sh
> +  '';
> +
> +  postPatch = ''
>  
>      # ensure the script uses the rsync package from nixpkgs
> -    substituteInPlace ../scripts/package.sh --replace "rsync" "${rsync}/bin/rsync"
> +    substituteInPlace ../scripts/package.sh --replace-fail "rsync" "${rsync}/bin/rsync"

```suggestion
    substituteInPlace ../scripts/package.sh --replace-fail "rsync" "${lib.getExe rsync}"
```
