From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packet: init at 0.3.4
Date: Mon, 02 Jun 2025 21:33:04 +0000
Message-ID: <413357.rc2122197831@nixpkgs.nixlore.dev>
In-Reply-To: <413357.patch.b33e2df22a19@nixpkgs.nixlore.dev>
References: <413357@nixpkgs.nixlore.dev> <413357.patch.b33e2df22a19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413357#discussion_r2122197831
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packet/package.nix b/pkgs/by-name/pa/packet/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = "${finalAttrs.src}/Cargo.lock";
> +    outputHashes = {
> +      "mdns-sd-0.10.4" = "sha256-y8pHtG7JCJvmWCDlWuJWJDbCGOheD4PN+WmOxnakbE4=";
> +      "rqs_lib-0.11.5" = "sha256-wD7ZQ5OvIrjNHy3f3ss3bgNJn3l+7cUJjokonCLGE9w=";
> +      "sys_metrics-0.2.7" = "sha256-hCialGTBTA7QdiqlTV6sBdiXpgDEB+96IWLFV2M+36o=";
> +    };
> +  };

This doesn't work in Nixpkgs because we don't allow something known as ["import-from-derivation"](https://nix.dev/manual/nix/2.29/language/import-from-derivation) (IFD). Simply put, the way `importCargoLock` works is that Nix has to parse the file and then produce the required Cargo dependencies, but to do that it has to build the source first, which means that one package would rely on the contents of another package and massively slow down evaluation times.

You can see that from the failing CI and by running `nix-build -A packet --option allow-import-from-derivation false`:

Error log
```console
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'packet-0.3.1'
         whose name attribute is located at /home/leah/coding/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:461:13

       … while evaluating attribute 'cargoDeps' of derivation 'packet-0.3.1'
         at /home/leah/coding/nixpkgs/pkgs/by-name/pa/packet/package.nix:34:3:
           33|
           34|   cargoDeps = rustPlatform.importCargoLock {
             |   ^
           35|     lockFile = "${finalAttrs.src}/Cargo.lock";

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot build '/nix/store/km6f90bh4lk2rmsbv17649jzck5bkqhn-source.drv^out' during evaluation because the option 'allow-import-from-derivation' is disabled
```
Why not just `fetchCargoVendor`? You wouldn't even need to specify Git hashes
```suggestion
  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs) src;
    hash = "..."; 
  };
```
