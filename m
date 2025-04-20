From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2025.4.1 -> 2025.4.5
Date: Sun, 20 Apr 2025 21:30:10 +0000
Message-ID: <399985.c2817347664@nixpkgs.nixlore.dev>
In-Reply-To: <399985@nixpkgs.nixlore.dev>
References: <399985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399985#issuecomment-2817347664
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two very similar test errors for darwin
```
       last 25 log lines:
       >
       > Location:
       >     src/http.rs:64:24
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       > ---- task::task_file_providers::remote_task_http::tests::test_http_remote_task_get_local_path_without_cache stdout ----
       >
       > thread 'task::task_file_providers::remote_task_http::tests::test_http_remote_task_get_local_path_without_cache' panicked at src/task/task_file_providers/remote_task_http.rs:145:72:
       > called `Result::unwrap()` on an `Err` value: error sending request for url (https://127.0.0.1:54104/myfile.py)
       >
       > Caused by:
       >    0: client error (Connect)
       >    1: record overflow
       >
       > Location:
       >     src/http.rs:64:24
       >
       >
       > failures:
       >     task::task_file_providers::remote_task_http::tests::test_http_remote_task_get_local_path_with_cache
       >     task::task_file_providers::remote_task_http::tests::test_http_remote_task_get_local_path_without_cache
       >
       > test result: FAILED(B. 196 passed; 2 failed; 0 ignored; 0 measured; 1 filtered out; finished in 2.02s
       >
       > error: test failed, to rerun pass `--bin mise`
```

This happens because of some changes in nixpkgs, not in mise.
If I rollback to 2025.4.1 on this branch directly the same tests fail on darwin.
