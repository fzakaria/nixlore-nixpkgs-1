From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.6.0 -> 0.8.0; rocksdb_8_11: init at 8.11.4
Date: Sun, 12 May 2024 22:09:27 +0000
Message-ID: <304812.rc1597723957@nixpkgs.nixlore.dev>
In-Reply-To: <304812.patch.02c18cc8f6c5@nixpkgs.nixlore.dev>
References: <304812@nixpkgs.nixlore.dev> <304812.patch.02c18cc8f6c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304812#discussion_r1597723957
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -25,13 +27,11 @@ rustPlatform.buildRustPackage {
> [...]
> +    hash = "sha256-Hpb7/GLrbZkruY3UTWdwIzwiwgcCT/JzFnUH5tCZaOQ=";
>      fetchSubmodules = true;
>    };
>  
> -  cargoLock = {
> -    lockFile = ./Cargo.lock;
> -  };
> +  cargoHash = "sha256-/q+27KM/syWmRUiXhrzRqG8arjD007jL5JedU4RGC20=";

Stalwart ships some interesting stuff like spamfilter config and a webinterface, that we could include into the derivation.
Possibly we could gate that with arguments, if you think tht is not generally needed.

i am doing it in my personal derivation (that i am testing atm) with the following snippet

```nix
  postInstall = ''
    mkdir -p $out/etc/stalwart $out/share/web/
    cp resources/config/spamfilter.toml $out/etc/stalwart/spamfilter.toml
    cp -r resources/config/spamfilter $out/etc/stalwart/
    cp resources/webadmin.zip $out/share/web/
  '';
```
