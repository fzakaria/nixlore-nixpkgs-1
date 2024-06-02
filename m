From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-brother-mfcl2800dw: init at 4.1.0-1
Date: Sun, 02 Jun 2024 14:58:46 +0000
Message-ID: <311949.rc1623467064@nixpkgs.nixlore.dev>
In-Reply-To: <311949.patch.15560bfca8a6@nixpkgs.nixlore.dev>
References: <311949@nixpkgs.nixlore.dev> <311949.patch.15560bfca8a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311949#discussion_r1623467064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-mfcl2800dw/package.nix b/pkgs/by-name/cu/cups-brother-mfcl2800dw/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +        # Make sure all executables have the necessary runtime dependencies available
> +        find "$out" -executable -and -type f | while read file; do
> +          wrapProgram "$file" --prefix PATH : "${lib.makeBinPath runtimeDeps}"
> +        done
> +
> +        # Symlink filter and ppd into a location where CUPS will discover it
> +        mkdir -p $out/lib/cups/filter
> +        mkdir -p $out/share/cups/model

```suggestion
        mkdir -p $out/lib/cups/filter $out/share/cups/model
```
