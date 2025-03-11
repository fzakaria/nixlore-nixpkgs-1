From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kitty: 0.39.1->0.40.0
Date: Tue, 11 Mar 2025 11:37:57 +0000
Message-ID: <388182.c2713818687@nixpkgs.nixlore.dev>
In-Reply-To: <388182@nixpkgs.nixlore.dev>
References: <388182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388182#issuecomment-2713818687
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is what I get on `x86_64-linux`
```
       last 25 log lines:
       >     dirfd = 52
       >     func = <built-in function rmdir>
       >     name = 'generated_completions'
       >     onexc = <function rmtree.<locals>.onexc at 0x7fffdfaef9c0>
       >     orig_entry = <DirEntry 'generated_completions'>
       >     path = '/build/tmpvgxe1dk9/.cache/fish/generated_completions'
       >     stack = []
       >   File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/shutil.py", line 662, in _rmtree_safe_fd
       >     os.rmdir(name, dir_fd=dirfd)
       >     dirfd = 52
       >     func = <built-in function rmdir>
       >     name = 'generated_completions'
       >     onexc = <function rmtree.<locals>.onexc at 0x7fffdfaef9c0>
       >     orig_entry = <DirEntry 'generated_completions'>
       >     path = '/build/tmpvgxe1dk9/.cache/fish/generated_completions'
       >     stack = []
       > OSError: [Errno 39] Directory not empty: '/build/tmpvgxe1dk9/.cache/fish/generated_completions'
       >
       > ----------------------------------------------------------------------
       > Ran 152 tests in 7.533s
       >
       > FAILED (errors=1, skipped=2)
       > All Go tests succeeded, ran in 7.7 seconds
       > Error: Some tests failed!
       > make: *** [Makefile:16: test] Error 1
       For full logs, run 'nix log /nix/store/fx4fvdkj8da1syqi2qsfmvgga8av3nlg-kitty-0.40.0.drv'.
error: builder for '/nix/store/fx4fvdkj8da1syqi2qsfmvgga8av3nlg-kitty-0.40.0.drv' failed with exit code 1
```
looks like OfBorg also produced the same result? looks similiar/same to issues seen in #388238.
