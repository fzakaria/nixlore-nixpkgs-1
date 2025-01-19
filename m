From: "TotalTaxAmount" <TotalTaxAmount@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] high-tide: init at 0.1.0
Date: Sun, 19 Jan 2025 01:10:24 +0000
Message-ID: <370085.rc1921306214@nixpkgs.nixlore.dev>
In-Reply-To: <370085.rc1921263433@nixpkgs.nixlore.dev>
References: <370085@nixpkgs.nixlore.dev> <370085.rc1921263433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370085#discussion_r1921306214
X-GitHub-Login: TotalTaxAmount
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/high-tide/package.nix b/pkgs/by-name/hi/high-tide/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    pkg-config
> +    libadwaita
> +  ];
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      # XDG_CACHE_HOME needs to be set, or high-tide will save images to its working dir.
> +      --prefix XDG_CACHE_HOME : "/tmp"

with
```
gappsWrapperArgs+=(
      # XDG_CACHE_HOME needs to be set, or high-tide will save images to its working dir.
      --prefix XDG_CACHE_HOME : "$HOME/.cache"
    )
```
High tide crashes with:
```
./HighTide           
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Traceback (most recent call last):
  File "/nix/store/2afapcyiwmmxp13281n58xhvq8rrxnzb-high-tide-0.1.0/bin/.HighTide-wrapped", line 46, in <module>
    sys.exit(main.main(VERSION))
             ^^^^^^^^^^^^^^^^^^
  File "/nix/store/2afapcyiwmmxp13281n58xhvq8rrxnzb-high-tide-0.1.0/share/HighTide/high_tide/main.py", line 140, in main
    app = TidalApplication()
          ^^^^^^^^^^^^^^^^^^
  File "/nix/store/2afapcyiwmmxp13281n58xhvq8rrxnzb-high-tide-0.1.0/share/HighTide/high_tide/main.py", line 47, in __init__
    variables.init()
  File "/nix/store/2afapcyiwmmxp13281n58xhvq8rrxnzb-high-tide-0.1.0/share/HighTide/high_tide/lib/variables.py", line 28, in init
    os.makedirs(IMG_DIR)
  File "<frozen os>", line 215, in makedirs
  File "<frozen os>", line 215, in makedirs
  File "<frozen os>", line 225, in makedirs
PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
```
Running `strings HighTide` it appears that nix is changing `$HOME` to `/homeless-shelter`:
```
/homeless-shelter/.cache
XDG_CACHE_HOME
```
This might have been the reason I made it cache in `/tmp` before and I just forgot. Not sure if there is a different way to do this.
