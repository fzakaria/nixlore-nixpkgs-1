From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gnucash: Build from existing gnucash package
Date: Tue, 08 Apr 2025 13:39:11 +0000
Message-ID: <387100.rc2033218039@nixpkgs.nixlore.dev>
In-Reply-To: <387100.rc2031593744@nixpkgs.nixlore.dev>
References: <387100@nixpkgs.nixlore.dev> <387100.rc2031593744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387100#discussion_r2033218039
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
> @@ -94,6 +103,20 @@ stdenv.mkDerivation rec {
>      })
>    ];
> 
> +  postPatch = ''
> +    patch -p0 <<END_PATCH

Thanks for the hint! The Nix documentation has led me to `replaceVars`. I now have the following added to `patches`:
```nix
    (replaceVars ./0005-python-env.patch {
      gnc_dbd_dir = "${libdbiDrivers}/lib/dbd";
      gsettings_schema_dir = glib.makeSchemaPath "${placeholder "out"}" "gnucash-${version}";
    })
```
This does replace the respective placeholders in the patch file, but `placeholder "out"` resolves to the path of the patch itself and not the gnucash derivation. I am not sure what I should alter to fix this :grimacing:
