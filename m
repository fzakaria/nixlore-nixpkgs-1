From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Tue, 19 Nov 2024 19:13:25 +0000
Message-ID: <356831.rc1848923759@nixpkgs.nixlore.dev>
In-Reply-To: <356831.patch.93b76d511e39@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev> <356831.patch.93b76d511e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#discussion_r1848923759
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

We can use derivation attributes directly as Bash variables.

```suggestion
    ${lib.getExe mpm} download --release "$version" --platforms glnxa64 --destination matlab --products "''${products[*]}"
```

In addition, wouldn't `--destination "$out"` be much simpler? That's what most fetchers would do.
