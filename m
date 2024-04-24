From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httm: 0.23.3 -> 0.31.6
Date: Wed, 24 Apr 2024 20:58:50 +0000
Message-ID: <267886.rc1578514318@nixpkgs.nixlore.dev>
In-Reply-To: <267886.rc1573728934@nixpkgs.nixlore.dev>
References: <267886@nixpkgs.nixlore.dev> <267886.rc1573728934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267886#discussion_r1578514318
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/httm/default.nix b/pkgs/tools/filesystems/httm/default.nix
> @@ -6,29 +6,41 @@
> [...]
>      owner = "kimono-koans";
>      repo = pname;
>      rev = version;
> -    hash = "sha256-yia7GEPemFVHzTkhrL7HejQsFO1zwpdUtq4DLdm4s2g=";
> +    hash = "sha256-iASl4chx0vcS+SWK65URWqsGmucFUavKrDBnnaffLu8=";
>    };
>  
> +  cargoHash = "";

I forgot how to update this. :sweat_smile: 
No matter if with or without that line, I get:
```
 nix profile install -f $NIXPKGS httm
error: build of '/nix/store/s4vqvaw8rsfpim196xg0sg5yxv2qp9lr-httm-0.38.1.drv' on 'ssh://nixBuild@builder' failed: builder for '/nix/store/s4vqvaw8rsfpim196xg0sg5yxv2qp9lr-httm-0.38.1.drv' failed with exit code 1;
       last 10 log lines:
       > ERROR: cargoHash or cargoSha256 is out of date
       >
       > Cargo.lock is not the same in /build/cargo-vendor-dir
       >
       > To fix the issue:
       > 1. Set cargoHash/cargoSha256 to an empty string: `cargoHash = "";`
       > 2. Build the derivation and wait for it to fail with a hash mismatch
       > 3. Copy the "got: sha256-..." value back into the cargoHash field
       >    You should have: cargoHash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=";
       >
       For full logs, run 'nix-store -l /nix/store/s4vqvaw8rsfpim196xg0sg5yxv2qp9lr-httm-0.38.1.drv'.
error: builder for '/nix/store/s4vqvaw8rsfpim196xg0sg5yxv2qp9lr-httm-0.38.1.drv' failed with exit code 1;
       last 10 log lines:
       > ERROR: cargoHash or cargoSha256 is out of date
       >
       > Cargo.lock is not the same in /build/cargo-vendor-dir
       >
       > To fix the issue:
       > 1. Set cargoHash/cargoSha256 to an empty string: `cargoHash = "";`
       > 2. Build the derivation and wait for it to fail with a hash mismatch
       > 3. Copy the "got: sha256-..." value back into the cargoHash field
       >    You should have: cargoHash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=";
       >
       For full logs, run 'nix log /nix/store/s4vqvaw8rsfpim196xg0sg5yxv2qp9lr-httm-0.38.1.drv'.
       ```
