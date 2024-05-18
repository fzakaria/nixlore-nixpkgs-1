From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.6.0 -> 0.8.0; rocksdb_8_11: init at 8.11.4
Date: Sat, 18 May 2024 16:16:43 +0000
Message-ID: <304812.rc1605812853@nixpkgs.nixlore.dev>
In-Reply-To: <304812.patch.def1398f8698@nixpkgs.nixlore.dev>
References: <304812@nixpkgs.nixlore.dev> <304812.patch.def1398f8698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304812#discussion_r1605812853
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26597,6 +26606,26 @@ with pkgs;
> [...]
> +      owner = "stalwartlabs";
> +      repo = "mail-server";
> +      rev = "v${version}";
> +      hash = "sha256-OHwUWSUW6ovLQTxnuUrolQGhxbhp4YqKSH+ZTpe2WXc=";
> +      fetchSubmodules = true;
> +    };
> +    cargoDeps = old.cargoDeps.overrideAttrs (_: {
> +      inherit src;

Tho i am fan here of the overriding, i am not sure if here is kind of a bug somewhere.
When building version 0.6.0 i have the following log

```
╰─ nix build .#stalwart-mail_0_6 --print-build-logs 
stalwart-mail_0_6> Running phase: unpackPhase
stalwart-mail_0_6> unpacking source archive /nix/store/k9ylwk1nvs9da7jh1piy1pbp8rk6f3xq-source
stalwart-mail_0_6> source root is source
stalwart-mail_0_6> Executing cargoSetupPostUnpackHook
stalwart-mail_0_6> unpacking source archive /nix/store/y6ncfqcyms9g4n6qhakc22zfqjlgqrrc-stalwart-mail-0.8.0-vendor.tar.gz

```
which sounds not correct to me.

```suggestion
      inherit src;
      name = "${pname}-${version}";
```

When we override the name, that in no longer the case.
