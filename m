From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: switch elfutils in for abandoned libelf
Date: Thu, 07 Mar 2024 22:33:22 +0000
Message-ID: <290034.c1984662771@nixpkgs.nixlore.dev>
In-Reply-To: <290034@nixpkgs.nixlore.dev>
References: <290034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290034#issuecomment-1984662771
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One test is failing :/
> 
> ```
>  93/341 glib:glib+core / autoptr                                                        OK               0.13s   56 subtests passed
>  94/341 glib:glib+core / regex                                                          ERROR            0.65s   killed by signal 6 SIGABRT
> >>> MALLOC_CHECK_=2 MALLOC_PERTURB_=203 LD_LIBRARY_PATH=/build/glib-2.78.4/build/glib:/build/glib-2.78.4/glib/.libs G_TEST_SRCDIR=/build/glib-2.78.4/glib/tests G_ENABLE_DIAGNOSTIC=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 G_DEBUG=gc-friendly G_TEST_BUILDDIR=/build/glib-2.78.4/build/glib/tests UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/glib-2.78.4/build/glib/tests/regex
>  95/341 glib:glib+core / shell                                                          OK               0.62s   51 subtests passed
>  96/341 glib:glib+core / include                                                        OK               0.36s   1 subtests passed
> ```

Does ofBorg not rebase before testing? 😮‍💨 

That's the test that's fixed in https://github.com/NixOS/nixpkgs/pull/292687. 

On a local rebased version I build successfully.

```
┏━ Dependency Graph with 2 roots:
┃ ┌─ ✔ desktop-file-utils-0.27 ⏱ 2s
┃ ├─ ✔ shared-mime-info-2.4 ⏱ 9s
┃ ✔ glib-2.78.4 ⏱ 5m13s
┃          ┌─ ✔ libmicrohttpd-0.9.77 ⏱ 42s
┃       ┌─ ✔ elfutils-0.190 ⏱ 1m13s
┃       │              ┌─ ✔ python3.11-execnet-2.0.2 ⏱ 6s
┃       │              │     ┌─ ✔ git-2.43.2 ⏱ 2m39s
┃       │              │  ┌─ ✔ python3.11-hatch-vcs-0.4.0 ⏱ 2s
┃       │              ├─ ✔ python3.11-filelock-3.13.1 ⏱ 9s
┃       │           ┌─ ✔ python3.11-pytest-xdist-3.5.0 ⏱ 8s
┃       │        ┌─ ✔ python3.11-requests-2.31.0 ⏱ 14s
┃       │     ┌─ ✔ python3.11-sphinx-7.2.6 ⏱ 2m43s
┃       │  ┌─ ✔ python3.11-pip-23.3.1 ⏱ 12s
┃       ├─ ✔ libselinux-3.6 ⏱ 20s
┃       ├─ ⏸ perl-5.38.2
┃    ┌─ ✔ glib-2.78.4 ⏱ 9m50s
┃    │  ┌─ ⏸ pkg-config-0.29.2
┃    ├─ ⏸ pkg-config-wrapper-0.29.2
┃ ┌─ ✔ check-pkg-config-gio-2.0-gobject-2.0-gthread-2.0
┃ ✔ check-meta-pkg-config-modules-for-glib-2.78.4 ⏱ 5m23s
┣━━━ Builds            │ Downloads       │ Host
┃        │ ✔ 461 │     │     │     │     │ localhost
┃        │       │     │     │ ↓ 2 │     │ https://cache.nixos.org
┗━ ∑ ⏵ 0 │ ✔ 461 │ ⏸ 5 │ ↓ 0 │ ↓ 2 │ ⏸ 0 │ Finished at 14:31:18 after 1h28m27s
/nix/store/6vzralsyq68i06jvm1g6b7wxyvy0janx-glib-2.78.4-bin
/nix/store/pgycahl8ws9pyq71iv48m9mxz0sw59g6-check-meta-pkg-config-modules-for-glib-2.78.4
/nix/store/wbi3ad6nxb1hpskhdk0jc7xfv71h9im6-glib-2.78.4-bin
```
