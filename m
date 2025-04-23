From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2025.4.1 -> 2025.4.11
Date: Wed, 23 Apr 2025 08:55:50 +0000
Message-ID: <400397.c2823555839@nixpkgs.nixlore.dev>
In-Reply-To: <400397@nixpkgs.nixlore.dev>
References: <400397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400397#issuecomment-2823555839
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/darwin-maintainers has anyone any idea what changed in the past month that made x86_64-darwin tests here fail?
It's interesting that aarch64-darwin work ok.
Also it's reproducible locally (I have a x86_64-darwin) and if I rollback mise version to the previous one it still fails, which indicates that it's not related to changes in mise, but in nixpkgs.

Seems like suddenly it has problems accessing ports on 127.0.0.1. The same happens for both failing tests. The log of the failing job is:
```bash
       last 25 log lines:
       >
       > Location:
       >     src/http.rs:74:24
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       > ---- task::task_file_providers::remote_task_http::tests::test_http_remote_task_get_local_path_without_cache stdout ----
       >
       > thread 'task::task_file_providers::remote_task_http::tests::test_http_remote_task_get_local_path_without_cache' panicked at src/task/task_file_providers/remote_task_http.rs:145:72:
       > called `Result::unwrap()` on an `Err` value: error sending request for url (https://127.0.0.1:59702/myfile.py)
       >
       > Caused by:
       >    0: client error (Connect)
       >    1: record overflow
       >
       > Location:
       >     src/http.rs:74:24
       >
       >
       > failures:
       >     task::task_file_providers::remote_task_http::tests::test_http_remote_task_get_local_path_with_cache
       >     task::task_file_providers::remote_task_http::tests::test_http_remote_task_get_local_path_without_cache
       >
       > test result: FAILED(B. 198 passed; 2 failed; 0 ignored; 0 measured; 1 filtered out; finished in 2.09s
       >
       > error: test failed, to rerun pass `--bin mise`
```
