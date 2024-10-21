From: "din14970" <din14970@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Calibre
Date: Mon, 21 Oct 2024 11:09:50 +0000
Message-ID: <350213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350213
X-GitHub-Login: din14970
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

I have calibre defined in `users.users.<my_user>.packages`, in my `configuration.nix`. I'm also using flakes and have updated to the latest commit (4c2fcb090b1f3e5b47eaa7bd33913b574a11e0a0) on `nixos-unstable`. To trigger, I use `nixos-rebuild`.

### Build log

Output of the command:
```
building the system configuration...
error: builder for '/nix/store/pnbs60kxzjql345dg97ckvk8wjcb16sq-calibre-7.16.0.drv' failed with exit code 139;
       last 10 log lines:
       > test_http_response (calibre.srv.tests.http.TestHTTP.test_http_response)
       > Test HTTP protocol responses ... ok [0.1 s]
       > test_range_parsing (calibre.srv.tests.http.TestHTTP.test_range_parsing)
       > Test parsing of Range header ... ok [0.0 s]
       > test_static_generation (calibre.srv.tests.http.TestHTTP.test_static_generation)
       > Test static generation ... ok [0.0 s]
       > Fontconfig error: Cannot load default config file: No such file: (null)
       > test_char_count (calibre.srv.tests.content.ContentTest.test_char_count) ... ok [0.2 s]
       > test_get (calibre.srv.tests.content.ContentTest.test_get)
       > Test /get ... /nix/store/ncv68hjnidcd2bm5abkhklrijhn0cgn6-stdenv-linux/setup: line 1721: 20766 Segmentation fault      (core dumped) python setup.py test ${EXCLUDED_FLAGS[@]}
       For full logs, run 'nix log /nix/store/pnbs60kxzjql345dg97ckvk8wjcb16sq-calibre-7.16.0.drv'.
error: 1 dependencies of derivation '/nix/store/sa41sjp7szwfcm01gbww2855fcj9h8zz-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/54lfj6xhi4kn8ybkfbkmskrc8cb0ryf5-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1kx0qrsvjsdvgakbq0jr1cl1k8fvrzjy-nixos-system-colormonsternix-24.11.20241018.4c2fcb0.drv' failed to build
```
The end of `nix log /nix/store/pnbs60kxzjql345dg97ckvk8wjcb16sq-calibre-7.16.0.drv`:
```
...
Test removal of books ... ok [1.5 s]
test_remove_formats (calibre.db.tests.add_remove.AddRemoveTest.test_remove_formats)
Test removal of formats from book records ... ok [0.3 s]
test_notes (calibre.db.tests.notes.NotesTest.test_notes) ... ok [1.2 s]
test_thumbnail_cache (calibre.db.tests.utils.UtilsTest.test_thumbnail_cache)
Test the operation of the thumbnail cache ... ok [0.0 s]
test_accept_encoding (calibre.srv.tests.http.TestHTTP.test_accept_encoding)
Test parsing of Accept-Encoding ... ok [0.0 s]
test_accept_language (calibre.srv.tests.http.TestHTTP.test_accept_language)
Test parsing of Accept-Language ... ok [0.1 s]
test_header_parsing (calibre.srv.tests.http.TestHTTP.test_header_parsing)
Test parsing of HTTP headers ... ok [0.0 s]
test_http_basic (calibre.srv.tests.http.TestHTTP.test_http_basic)
Test basic HTTP protocol conformance ... ok [0.2 s]
test_http_response (calibre.srv.tests.http.TestHTTP.test_http_response)
Test HTTP protocol responses ... ok [0.1 s]
test_range_parsing (calibre.srv.tests.http.TestHTTP.test_range_parsing)
Test parsing of Range header ... ok [0.0 s]
test_static_generation (calibre.srv.tests.http.TestHTTP.test_static_generation)
Test static generation ... ok [0.0 s]
Fontconfig error: Cannot load default config file: No such file: (null)
test_char_count (calibre.srv.tests.content.ContentTest.test_char_count) ... ok [0.2 s]
test_get (calibre.srv.tests.content.ContentTest.test_get)
Test /get ... /nix/store/ncv68hjnidcd2bm5abkhklrijhn0cgn6-stdenv-linux/setup: line 1721: 20766 Segmentation fault      (core dumped) python setup.py test ${EXCLUDED_FLAGS[@]}
```
### Additional context

* I've noticed https://github.com/NixOS/nixpkgs/pull/349884 which could potentially fix the issue (?) but it has not hit `nixos-unstable`.
* I was able to rebuild the system using an overlay specifically for calibre from `nixos-24.05`.
* I've noticed some other issues related to calibre and qt6, not sure if this is related or separate.

### Notify maintainers

@pSub

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.11 (Vicuna), 24.11.20241018.4c2fcb0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/riqkpszjqk02bi1wppfg8ip5xvh102qd-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350213
