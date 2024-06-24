From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thin-provisioning-tools: add symlinks for compatability
Date: Mon, 24 Jun 2024 09:16:51 +0000
Message-ID: <317032.rc1650657966@nixpkgs.nixlore.dev>
In-Reply-To: <317032.patch.d187d9b54a31@nixpkgs.nixlore.dev>
References: <317032@nixpkgs.nixlore.dev> <317032.patch.d187d9b54a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317032#discussion_r1650657966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/thin-provisioning-tools/default.nix b/pkgs/tools/misc/thin-provisioning-tools/default.nix
> @@ -25,6 +25,29 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      ln -s $out/bin/pdata_tools $out/bin/thin_dump
> +      ln -s $out/bin/pdata_tools $out/bin/thin_ls
> +      ln -s $out/bin/pdata_tools $out/bin/thin_metadata_size
> +      ln -s $out/bin/pdata_tools $out/bin/thin_repair
> +      ln -s $out/bin/pdata_tools $out/bin/thin_restore
> +      ln -s $out/bin/pdata_tools $out/bin/thin_rmap
> +      ln -s $out/bin/pdata_tools $out/bin/thin_trim
> +    '';

```suggestion
    ln -s $out/bin/pdata_tools $out/bin/cache_check
    ln -s $out/bin/pdata_tools $out/bin/cache_dump
    ln -s $out/bin/pdata_tools $out/bin/cache_metadata_size
    ln -s $out/bin/pdata_tools $out/bin/cache_repair
    ln -s $out/bin/pdata_tools $out/bin/cache_restore
    ln -s $out/bin/pdata_tools $out/bin/cache_writeback
    ln -s $out/bin/pdata_tools $out/bin/era_check
    ln -s $out/bin/pdata_tools $out/bin/era_dump
    ln -s $out/bin/pdata_tools $out/bin/era_invalidate
    ln -s $out/bin/pdata_tools $out/bin/era_restore
    ln -s $out/bin/pdata_tools $out/bin/thin_check
    ln -s $out/bin/pdata_tools $out/bin/thin_delta
    ln -s $out/bin/pdata_tools $out/bin/thin_dump
    ln -s $out/bin/pdata_tools $out/bin/thin_ls
    ln -s $out/bin/pdata_tools $out/bin/thin_metadata_size
    ln -s $out/bin/pdata_tools $out/bin/thin_repair
    ln -s $out/bin/pdata_tools $out/bin/thin_restore
    ln -s $out/bin/pdata_tools $out/bin/thin_rmap
    ln -s $out/bin/pdata_tools $out/bin/thin_trim
  '';
```
