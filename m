From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pyqt6 (calibre dependency)
Date: Sat, 19 Oct 2024 12:33:02 +0000
Message-ID: <348845.c2423819244@nixpkgs.nixlore.dev>
In-Reply-To: <348845@nixpkgs.nixlore.dev>
References: <348845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348845#issuecomment-2423819244
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR is now in nixos-unstable.
But I still get:

```
calibre> Test /get ... /nix/store/ncv68hjnidcd2bm5abkhklrijhn0cgn6-stdenv-linux/setup: line 1721: 20784 Segmentation fault      (core dumped) python setup.py test ${EXCLUDED_FLAGS[@]}
error: builder for '/nix/store/pnbs60kxzjql345dg97ckvk8wjcb16sq-calibre-7.16.0.drv' failed with exit code 139;
       last 25 log lines:
       > test_read (calibre.db.tests.reading.ReadingTest.test_read)
       > Test the reading of data from the database ... ok [0.3 s]
       > test_restrictions (calibre.db.tests.reading.ReadingTest.test_restrictions)
       > Test searching with and without restrictions ... ok [0.3 s]
       > test_search_caching (calibre.db.tests.reading.ReadingTest.test_search_caching)
       > Test caching of searches ... ok [0.5 s]
       > test_searching (calibre.db.tests.reading.ReadingTest.test_searching)
       > Test searching returns the same data for both backends ... ok [0.6 s]
       > test_serialize_metadata (calibre.db.tests.reading.ReadingTest.test_serialize_metadata) ... ok [0.2 s]
       > test_sorting (calibre.db.tests.reading.ReadingTest.test_sorting)
       > Test sorting ... ok [3.8 s]
       > test_storing_conversion_options (calibre.db.tests.reading.ReadingTest.test_storing_conversion_options) ... ok [0.3 s]
       > test_template_db_functions (calibre.db.tests.reading.ReadingTest.test_template_db_functions) ... ok [0.4 s]
       > test_library_id_construction (calibre.srv.tests.routes.TestRouter.test_library_id_construction) ... ok [0.0 s]
       > test_route_construction (calibre.srv.tests.routes.TestRouter.test_route_construction)
       > Test route construction ... ok [0.0 s]
       > test_route_finding (calibre.srv.tests.routes.TestRouter.test_route_finding)
       > Test route finding ... ok [0.0 s]
       > test_basic_css_transforms (calibre.srv.tests.fast_css_transform.TestTransform.test_basic_css_transforms) ... ok [0.0 s]
       > test_number_parsing (calibre.srv.tests.fast_css_transform.TestTransform.test_number_parsing) ... ok [0.0 s]
       > test_websocket_perf (calibre.srv.tests.web_sockets.WebSocketTest.test_websocket_perf) ... ok [0.6 s]
       > Fontconfig error: Cannot load default config file: No such file: (null)
       > test_char_count (calibre.srv.tests.content.ContentTest.test_char_count) ... ok [0.3 s]
       > test_get (calibre.srv.tests.content.ContentTest.test_get)
       > Test /get ... /nix/store/ncv68hjnidcd2bm5abkhklrijhn0cgn6-stdenv-linux/setup: line 1721: 20784 Segmentation fault      (core dumped) python setup.py test ${EXCLUDED_FLAGS[@]}
       For full logs, run 'nix log /nix/store/pnbs60kxzjql345dg97ckvk8wjcb16sq-calibre-7.16.0.drv'.
error: 1 dependencies of derivation '/nix/store/smsjmjw5cn1x1pg430sql6nxzyschdvv-calibre-7.16.0_fish-completions.drv' failed to build
``` 

Was anyone able to build it yet?
