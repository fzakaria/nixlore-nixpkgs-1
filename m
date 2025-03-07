From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: add PATH wrapper
Date: Fri, 07 Mar 2025 19:22:47 +0000
Message-ID: <386768.rc1985576124@nixpkgs.nixlore.dev>
In-Reply-To: <386768.rc1979494536@nixpkgs.nixlore.dev>
References: <386768@nixpkgs.nixlore.dev> <386768.rc1979494536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386768#discussion_r1985576124
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binwalk/package.nix b/pkgs/by-name/bi/binwalk/package.nix
> @@ -110,6 +96,31 @@ rustPlatform.buildRustPackage rec {
> [...]
> +        lz4
> +        lzfse
> +        lzop
> +        sasquatch
> +        srec2bin
> +        gnutar
> +        sleuthkit
> +        unrar

After exploring the source code a bit, I think you could just set `extractor` to `None` for rar archives in [`src/magic.rs:570`](https://github.com/ReFirmLabs/binwalk/blob/v3.1.0/src/magic.rs#L570) and perhaps remove the rar extractor module in [`src/extractors/rar.rs`](https://github.com/ReFirmLabs/binwalk/blob/v3.1.0/src/extractors/rar.rs) and [`src/extractors.rs:167`](https://github.com/ReFirmLabs/binwalk/blob/v3.1.0/src/extractors.rs#L167) to make sure it isn't used anywhere else.

```nix
  postPatch = lib.optionalString (!enableUnfree) ''
    rm src/extractors/rar.rs
    substituteInPlace src/extractors.rs \
      --replace-fail "pub mod rar;" ""
    substituteInPlace src/magic.rs \
      --replace-fail "Some(extractors::rar::rar_extractor())" "None"
  '';
```
