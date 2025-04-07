From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Mon, 07 Apr 2025 10:11:07 +0000
Message-ID: <396271.rc2030924268@nixpkgs.nixlore.dev>
In-Reply-To: <396271.patch.2304860b302a@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.patch.2304860b302a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2030924268
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedownloadmanager/package.nix b/pkgs/by-name/fr/freedownloadmanager/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +  preFixup = ''
> +    local lib_dir="$out/opt/freedownloadmanager/lib"
> +    rm -vf $lib_dir/libQt6*.so.6
> +    rm -vf $lib_dir/libicu*.so.*
> +    rm -vf $lib_dir/libcrypto.so*
> +    rm -vf $lib_dir/libssl.so*
> +    rm -vrf $out/opt/freedownloadmanager/qml

I know I was in favour of this line (because of my ignorance combined with `nix-ld`...), but it's causing problems already.
```suggestion
```
