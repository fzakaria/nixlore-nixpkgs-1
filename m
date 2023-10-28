From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: use system compression programs
Date: Sat, 28 Oct 2023 12:59:12 +0000
Message-ID: <263848.rc1375251528@nixpkgs.nixlore.dev>
In-Reply-To: <263848.patch.7bdbfcf9df25@nixpkgs.nixlore.dev>
References: <263848@nixpkgs.nixlore.dev> <263848.patch.7bdbfcf9df25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263848#discussion_r1375251528
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/peazip/default.nix b/pkgs/tools/archivers/peazip/default.nix
> @@ -16,16 +18,20 @@
> [...]
>      rev = version;
> -    hash = "sha256-to5VhuTomw33WRWrtSIMF/SD+KVXsUKmSrJ84BNatqw=";
> +    hash = "sha256-3nRptI2i5t4Ds9RisxTV/MqRXEz2aNJ4hhIBh2/9Zz8=";
>    };
>    sourceRoot = "${src.name}/peazip-sources";
>  
> +  postPatch = ''
> +    substituteInPlace dev/peach.pas --replace "  HSYSBIN       = 0;" "  HSYSBIN       = 2;"

This makes peazip compile so that it will use the compression and archiver executables in it's PATH.
