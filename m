From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Thu, 21 Nov 2024 22:53:24 +0000
Message-ID: <356831.rc1853053907@nixpkgs.nixlore.dev>
In-Reply-To: <356831.rc1848923759@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev> <356831.rc1848923759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#discussion_r1853053907
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/matlab/fetcher.nix b/pkgs/applications/science/math/matlab/fetcher.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "matlab-download";
> +  inherit version;
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    # As mpm is bubblewrapped, it cannot write to $out directly
> +    ${mpm}/bin/mpm download --release ${version} --platforms glnxa64 --destination matlab --products ${lib.escapeShellArgs products}

Ah! I got it.

How about

```suggestion
    ${mpm}/bin/mpm download --release "$version" --platforms glnxa64 --destination matlab --products "$products"
```
