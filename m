From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: fix --self-contained builds
Date: Wed, 17 Apr 2024 13:52:05 +0000
Message-ID: <304780.c2061317352@nixpkgs.nixlore.dev>
In-Reply-To: <304780@nixpkgs.nixlore.dev>
References: <304780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304780#issuecomment-2061317352
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

marked draft because this causes errors like:

```
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
auto-patchelf: 4 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libssl.so wanted by /nix/store/yy4ki3gc6by3l7bqmv8080j2nzwnfnz8-inklecate-1.1.1/lib/inklecate/inklecate
error: auto-patchelf could not satisfy dependency libgssapi_krb5.so wanted by /nix/store/yy4ki3gc6by3l7bqmv8080j2nzwnfnz8-inklecate-1.1.1/lib/inklecate/inklecate
error: auto-patchelf could not satisfy dependency libicui18n.so wanted by /nix/store/yy4ki3gc6by3l7bqmv8080j2nzwnfnz8-inklecate-1.1.1/lib/inklecate/inklecate
error: auto-patchelf could not satisfy dependency libicuuc.so wanted by /nix/store/yy4ki3gc6by3l7bqmv8080j2nzwnfnz8-inklecate-1.1.1/lib/inklecate/inklecate
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
error: builder for '/nix/store/yy8jvn06xzwb457jn0kxbr6vg92xwwyv-inklecate-1.1.1.drv' failed with exit code 1;
       last 10 log lines:
       >     libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
       > setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
       > auto-patchelf: 4 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libssl.so wanted by /nix/store/yy4ki3gc6by3l7bqmv8080j2nzwnfnz8-inklecate-1.1.1/lib/inklecate/inklecate
       > error: auto-patchelf could not satisfy dependency libgssapi_krb5.so wanted by /nix/store/yy4ki3gc6by3l7bqmv8080j2nzwnfnz8-inklecate-1.1.1/lib/inklecate/inklecate
       > error: auto-patchelf could not satisfy dependency libicui18n.so wanted by /nix/store/yy4ki3gc6by3l7bqmv8080j2nzwnfnz8-inklecate-1.1.1/lib/inklecate/inklecate
       > error: auto-patchelf could not satisfy dependency libicuuc.so wanted by /nix/store/yy4ki3gc6by3l7bqmv8080j2nzwnfnz8-inklecate-1.1.1/lib/inklecate/inklecate
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/yy8jvn06xzwb457jn0kxbr6vg92xwwyv-inklecate-1.1.1.drv'.
```
