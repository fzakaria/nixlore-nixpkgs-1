From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfitsio: 4.3.1 -> 4.4.0
Date: Thu, 29 Feb 2024 14:42:51 +0000
Message-ID: <292318.r1909072196@nixpkgs.nixlore.dev>
In-Reply-To: <292318@nixpkgs.nixlore.dev>
References: <292318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292318#pullrequestreview-1909072196
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changelog:

> Version 4.4.0 - Feb 2024
> 
>   - Reorganization of helper utility code; added fitsverify
> 
>   - CMakeLists.txt: Changed install location of cfitsio-targets.cmake
>     to conform with the one listed in cfitsio-config.cmake.in (i.e.
>     including the extra "cfitsio" subdir of lib/cmake).
> 
>   - calculator functions that read GTIs do more correct validity
>     checking of GTI input files
>   
>   - fits_insert_rows now works if input table starts with both no rows
>     and no columns
> 
>   - Can now write internal memory files of size > 2^32 directly to a
>     gzip-compressed output file.
>     
>   - Added support for unsigned long long types to fits_update_key.
>   
>   - Added ability for Windows builds to handle UTF-8 needed for reading
>     filenames with non-ASCII characters.
>     
>   - Added 2-byte int test to speed.c utility.
>   
>   - Made fix to http file handler to expand the allowed URL length.

I built locally on Linux (non-NixOS) and performed basic tests and things seems ok.

I'd suggest that we also build the "utils" target (which now also include `fitsverify`), but that should then be made in a separate PR?

Reviewed-by: xbreak <xbreak@users.noreply.github.com>
