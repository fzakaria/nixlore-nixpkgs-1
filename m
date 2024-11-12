From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.ariadne
Date: Tue, 12 Nov 2024 03:06:14 +0000
Message-ID: <355330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355330
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Just bisected this so wanted to fill out a bug report real quick.)

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `python312Packages.ariadne`

### Build log
```
error: builder for '/nix/store/mg2g77q254xpciagqfhkbq3l8c7rj8q0-python3.12-ariadne-0.23.0.drv' failed with exit code 1;
       last 25 log lines:
       >                 }
       >             )
       >             ws.send_json(
       >                 {
       >                     "type": GraphQLTransportWSHandler.GQL_SUBSCRIBE,
       >                     "id": "test1",
       >                     "payload": {"query": "subscription { ping }"},
       >                 }
       >             )
       >             ws.receive_json()
       >
       > >           with pytest.raises(WebSocketDisconnect) as exc_info:
       > E           Failed: DID NOT RAISE <class 'starlette.websockets.WebSocketDisconnect'>
       >
       > tests/asgi/test_websockets_graphql_transport_ws.py:832: Failed
       > --------------------------- snapshot report summary ----------------------------
       > 57 snapshots passed. 9 unused snapshots deleted.
       >
       > Deleted test_query_is_executed_for_multipart_form_request_with_file, test_query_is_executed_for_multipart_request_with_large_file_with_tracing (tests/asgi/__snapshots__/test_query_execution.ambr)
       > Deleted test_attempt_parse_non_json_request_body_raises_bad_request_error, test_attempt_parse_non_json_request_raises_bad_request_error, test_attempt_parse_request_missing_content_type_raises_bad_request_error (tests/asgi/__snapshots__/test_request_data_reading.ambr)
       > Deleted test_query_is_executed_for_multipart_form_request_with_file (tests/wsgi/__snapshots__/test_query_execution.ambr)
       > Deleted test_attempt_parse_non_json_request_body_raises_bad_request_error, test_attempt_parse_non_json_request_raises_bad_request_error, test_attempt_parse_request_missing_content_type_raises_bad_request_error (tests/wsgi/__snapshots__/test_request_data_reading.ambr)
       > =========================== short test summary info ============================
       > FAILED tests/asgi/test_websockets_graphql_transport_ws.py::test_duplicate_operation_id_graphql_transport_ws - Failed: DID NOT RAISE <class 'starlette.websockets.WebSocketDisconnect'>
       > ============ 1 failed, 561 passed, 9 deselected, 1 xpassed in 2.34s ============
       For full logs, run 'nix log /nix/store/mg2g77q254xpciagqfhkbq3l8c7rj8q0-python3.12-ariadne-0.23.0.drv'.
```
### Additional context

Bisected to 55b8cf05038f383fa655f60b5ce887d25c4df7c1 from #345326. cc @mweinelt

### Notify maintainers

@samuela

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355330
