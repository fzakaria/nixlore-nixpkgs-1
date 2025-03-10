From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxModules.zip: init
Date: Mon, 10 Mar 2025 17:24:48 +0000
Message-ID: <388627.c2711318822@nixpkgs.nixlore.dev>
In-Reply-To: <388627@nixpkgs.nixlore.dev>
References: <388627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388627#issuecomment-2711318822
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The errors for darwin are:

```
/nix/store/ll06cclccn619m6q8hfcp4m20agahx4z-zip/ngx_http_zip_file.c:282:26: error: incompatible pointer types assigning to 'iconv_t *' (aka 'struct __tag_iconv_t **') from 'iconv_t' (aka 'struct __tag_iconv_t *') [-Werror,-Wincompatible-pointer-types]
  282 |                 iconv_cd = iconv_open((const char *)encoding, "utf-8");
      |                          ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/ll06cclccn619m6q8hfcp4m20agahx4z-zip/ngx_http_zip_file.c:283:30: error: comparison of distinct pointer types ('iconv_t *' (aka 'struct __tag_iconv_t **') and 'iconv_t' (aka 'struct __tag_iconv_t *')) [-Werror,-Wcompare-distinct-pointer-types]
  283 |                 if (iconv_cd == (iconv_t)(-1)) {
      |                     ~~~~~~~~ ^  ~~~~~~~~~~~~~
/nix/store/ll06cclccn619m6q8hfcp4m20agahx4z-zip/ngx_http_zip_file.c:337:23: error: incompatible pointer types passing 'iconv_t *' (aka 'struct __tag_iconv_t **') to parameter of type 'iconv_t' (aka 'struct __tag_iconv_t *'); dereference with * [-Werror,-Wincompatible-pointer-types]
  337 |                 iconv(iconv_cd, NULL, NULL, NULL, NULL);
      |                       ^~~~~~~~
      |                       *
/nix/store/xchqc43a13p1vrdxi4sklsfm0ybm26mk-libiconv-109-dev/include/iconv.h:71:21: note: passing argument to parameter here
   71 | size_t  iconv(iconv_t, char ** __restrict,
      |                      ^
/nix/store/ll06cclccn619m6q8hfcp4m20agahx4z-zip/ngx_http_zip_file.c:340:23: error: incompatible pointer types passing 'iconv_t *' (aka 'struct __tag_iconv_t **') to parameter of type 'iconv_t' (aka 'struct __tag_iconv_t *'); dereference with * [-Werror,-Wincompatible-pointer-types]
  340 |                 iconv(iconv_cd, (char **)&in, &inlen, (char **)&p, &outleft);
      |                       ^~~~~~~~
      |                       *
/nix/store/xchqc43a13p1vrdxi4sklsfm0ybm26mk-libiconv-109-dev/include/iconv.h:71:21: note: passing argument to parameter here
   71 | size_t  iconv(iconv_t, char ** __restrict,
      |                      ^
/nix/store/ll06cclccn619m6q8hfcp4m20agahx4z-zip/ngx_http_zip_file.c:413:21: error: incompatible pointer types passing 'iconv_t *' (aka 'struct __tag_iconv_t **') to parameter of type 'iconv_t' (aka 'struct __tag_iconv_t *'); dereference with * [-Werror,-Wincompatible-pointer-types]
  413 |         iconv_close(iconv_cd);
      |                     ^~~~~~~~
      |                     *
/nix/store/xchqc43a13p1vrdxi4sklsfm0ybm26mk-libiconv-109-dev/include/iconv.h:74:24: note: passing argument to parameter here
   74 | int     iconv_close(iconv_t);
      |                            ^
```
