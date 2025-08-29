From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tribler: 7.14.0 -> 8.2.3
Date: Fri, 29 Aug 2025 17:18:25 +0000
Message-ID: <388333.c3237713245@nixpkgs.nixlore.dev>
In-Reply-To: <388333@nixpkgs.nixlore.dev>
References: <388333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388333#issuecomment-3237713245
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tribler fails to build because of a problem with webargs (linux x86_64)

```
error: Cannot build '/nix/store/45pb7pk172ds9dn8ay36qm1gvrra7vp0-python3.13-webargs-8.7.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/m2vcchx15n86wndih7fvqzpldx0rdxq3-python3.13-webargs-8.7.0
         /nix/store/zw3wj8kc1x0zwzy6c4rc4ir82fvm9mh9-python3.13-webargs-8.7.0-dist
       Last 25 log lines:
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_use_args_decorator
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_use_args_with_path_param
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_use_args_with_validation
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_use_kwargs_decorator
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_use_kwargs_with_path_param
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_parsing_headers
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_parsing_cookies
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_parse_nested_json
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_parse_nested_many_json
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_parse_nested_many_missing
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_empty_json
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_empty_json_with_headers
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_invalid_json
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_content_type_mismatch[/echo_json-{"name": "foo"}-application/x-www-form-urlencoded]
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_content_type_mismatch[/echo_form-payload1-application/json]
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_parse_match_info
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_use_args_on_method_handler
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_multiple_args
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_nested_many_with_data_key
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_schema_as_kwargs_view
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_empty_json_body
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_use_args_multiple
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_validation_error_returns_422_response
       > ERROR tests/test_tornadoparser.py::TestJSONArgs::test_it_should_handle_type_error_on_load_json
       > ============ 455 passed, 4 skipped, 2 warnings, 48 errors in 2.37s =============
       For full logs, run:
         nix log /nix/store/45pb7pk172ds9dn8ay36qm1gvrra7vp0-python3.13-webargs-8.7.0.drv
error: Cannot build '/nix/store/3fzq1ywd7irj22wnfdn8dmrq3knw5g7z-python3.13-aiohttp-apispec-3.0.0b2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7bva0r70y6b890wcy7iv24ma67if1pvi-python3.13-aiohttp-apispec-3.0.0b2-dist
         /nix/store/dcc141kn4gvhadd5zjhza1fi4s17h5kw-python3.13-aiohttp-apispec-3.0.0b2
error: Cannot build '/nix/store/a1y5wpx45vs7x4f4iv4i6yd16g2ap97j-python3.13-pyipv8-3.0.2197-unstable-2025-07-29.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/16ngyk24yx7gwp0igszsijl31ani7xky-python3.13-pyipv8-3.0.2197-unstable-2025-07-29
         /nix/store/g9r8kwfd0i6kl3cy2sh9vcmw5v6slrpf-python3.13-pyipv8-3.0.2197-unstable-2025-07-29-dist
error: Cannot build '/nix/store/x6fhjdnyyga3d4wz4k42azkrddca7fl3-python3.12-webargs-8.7.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/0pni3dl4czb4f4xcccf7djy4zahxcrw7-python3.12-webargs-8.7.0
         /nix/store/5lbxslv3harlyd15jqi75jzlbdds28y3-python3.12-webargs-8.7.0-dist
       Last 25 log lines:
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_use_args_decorator
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_use_args_with_path_param
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_use_args_with_validation
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_use_kwargs_decorator
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_use_kwargs_with_path_param
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_parsing_headers
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_parsing_cookies
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_parse_nested_json
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_parse_nested_many_json
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_parse_nested_many_missing
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_empty_json
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_empty_json_with_headers
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_invalid_json
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_content_type_mismatch[/echo_json-{"name": "foo"}-application/x-www-form-urlencoded]
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_content_type_mismatch[/echo_form-payload1-application/json]
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_parse_match_info
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_use_args_on_method_handler
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_multiple_args
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_nested_many_with_data_key
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_schema_as_kwargs_view
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_empty_json_body
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_use_args_multiple
       > ERROR tests/test_aiohttpparser.py::TestAIOHTTPParser::test_validation_error_returns_422_response
       > ERROR tests/test_tornadoparser.py::TestJSONArgs::test_it_should_handle_type_error_on_load_json
       > ============ 455 passed, 4 skipped, 2 warnings, 48 errors in 2.71s =============
       For full logs, run:
         nix log /nix/store/x6fhjdnyyga3d4wz4k42azkrddca7fl3-python3.12-webargs-8.7.0.drv
error: Cannot build '/nix/store/hipv63mv3q873y6wid0ys8jdrp8pmqjk-python3.12-aiohttp-apispec-3.0.0b2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3n8mfj0rb3iyil3z1sx8xyf343m48r52-python3.12-aiohttp-apispec-3.0.0b2
         /nix/store/jp3jm9irli998kpz67q6ynyn72zl7xvq-python3.12-aiohttp-apispec-3.0.0b2-dist
error: Cannot build '/nix/store/jlpanxlx64x2b32civ94nv7jcgzaj50c-python3.12-pyipv8-3.0.2197-unstable-2025-07-29.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/sz3ri1ns3pvdzabc59chsl53xq7f9kh8-python3.12-pyipv8-3.0.2197-unstable-2025-07-29-dist
         /nix/store/zsq7ajv7hq74s61g3cbyy7gpfy99bks8-python3.12-pyipv8-3.0.2197-unstable-2025-07-29
```
