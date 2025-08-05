From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatito: Fix broken package
Date: Tue, 05 Aug 2025 21:53:04 +0000
Message-ID: <404970.rc2255421782@nixpkgs.nixlore.dev>
In-Reply-To: <404970.patch.72b12e7c03bd@nixpkgs.nixlore.dev>
References: <404970@nixpkgs.nixlore.dev> <404970.patch.72b12e7c03bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404970#discussion_r2255421782
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatito/package.nix b/pkgs/by-name/fl/flatito/package.nix
> @@ -1,44 +1,25 @@
> [...]
>      homepage = "https://github.com/ceritium/flatito";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ rucadi ];
> -    platforms = platforms.unix;
> +    license = [ lib.licenses.mit ];
> +    maintainers = [ lib.maintainers.rucadi ];
>      mainProgram = "flatito";
> +    platforms = [ lib.platforms.unix ];

This causes the package to be marked as unsupported:
```
       error: Package ‘flatito-1.4.5’ in /home/sigmanificient/repos/nixpkgs/pkgs/by-name/fl/flatito/package.nix:18 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [
           [
             "i686-cygwin"
             ...
             "x86_64-linux"
             ... (shorten for brevity)
           ]
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.
```
Notice the nested array!

```suggestion
    platforms = lib.platforms.unix;
```
