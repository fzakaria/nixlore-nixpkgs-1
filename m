From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vobcopy: 1.2.0 -> 1.2.1; change upstream
Date: Wed, 18 Jun 2025 14:33:17 +0000
Message-ID: <416156.c2984468979@nixpkgs.nixlore.dev>
In-Reply-To: <416156@nixpkgs.nixlore.dev>
References: <416156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416156#issuecomment-2984468979
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still need to fix on Darwin:

## `nixpkgs-review` result for [#416156](https://github.com/NixOS/nixpkgs/pull/416156)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 416156 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15735402145

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- vobcopy

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- vobcopy

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- vobcopy

---

Error logs: `x86_64-darwin`

vobcopy
<pre>  176 |        if( !strcmp( path, buf.f_mntonname ) )
      |                           ~~~ ^
dvd.c:183:24: error: no member named 'f_mntfromname' in 'struct statvfs'
  183 |            strcat(device, buf.f_mntfromname + 5);
      |                           ~~~ ^
/nix/store/sjhayh3763d02l76flkf2smzkwkjsfpq-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/secure/_string.h:135:33: note: expanded from macro 'strcat'
  135 |                 __builtin___strcat_chk (dest, __VA_ARGS__, __darwin_obsz (dest))
      |                                               ^~~~~~~~~~~
dvd.c:187:29: error: no member named 'f_mntfromname' in 'struct statvfs'
  187 |          strcpy(device, buf.f_mntfromname);
      |                         ~~~ ^
/nix/store/sjhayh3763d02l76flkf2smzkwkjsfpq-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/secure/_string.h:84:33: note: expanded from macro 'strcpy'
   84 |                 __builtin___strcpy_chk (dest, __VA_ARGS__, __darwin_obsz (dest))
      |                                               ^~~~~~~~~~~
2 warnings and 3 errors generated.
make[2]: *** [Makefile:511: dvd.o] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-vobcopy-1.2.1.drv-0/source'
make[1]: *** [Makefile:612: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-vobcopy-1.2.1.drv-0/source'
make: *** [Makefile:392: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- vobcopy

---

Error logs: `aarch64-darwin`

vobcopy
<pre>  176 |        if( !strcmp( path, buf.f_mntonname ) )
      |                           ~~~ ^
dvd.c:183:24: error: no member named 'f_mntfromname' in 'struct statvfs'
  183 |            strcat(device, buf.f_mntfromname + 5);
      |                           ~~~ ^
/nix/store/bbq3psy4xax2xyw39fmlihql4czpca7k-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/secure/_string.h:135:33: note: expanded from macro 'strcat'
  135 |                 __builtin___strcat_chk (dest, __VA_ARGS__, __darwin_obsz (dest))
      |                                               ^~~~~~~~~~~
dvd.c:187:29: error: no member named 'f_mntfromname' in 'struct statvfs'
  187 |          strcpy(device, buf.f_mntfromname);
      |                         ~~~ ^
/nix/store/bbq3psy4xax2xyw39fmlihql4czpca7k-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/secure/_string.h:84:33: note: expanded from macro 'strcpy'
   84 |                 __builtin___strcpy_chk (dest, __VA_ARGS__, __darwin_obsz (dest))
      |                                               ^~~~~~~~~~~
2 warnings and 3 errors generated.
make[2]: *** [Makefile:511: dvd.o] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-vobcopy-1.2.1.drv-0/source'
make[1]: *** [Makefile:612: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-vobcopy-1.2.1.drv-0/source'
make: *** [Makefile:392: all] Error 2</pre>
