From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland-run: init at 0.0.2
Date: Mon, 18 Dec 2023 13:16:02 +0000
Message-ID: <273453.c1860473494@nixpkgs.nixlore.dev>
In-Reply-To: <273453@nixpkgs.nixlore.dev>
References: <273453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273453#issuecomment-1860473494
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `xwfb-run` hides this error, going by the strace, but i managed to invoke it such that we can see it:
```
[nix-shell:/dev/shm/nixpkgs-review/pr-273453-2]$ results/xwayland-run/bin/wlheadless-run -- results/xwayland-run/bin/xwayland-run -- env
...
Traceback (most recent call last):
  File "/nix/store/78l48rcbzmjnwiv29mj2pz3s6rbgyk73-xwayland-run-0.0.2/bin/..xwayland-run-wrapped-wrapped", line 70, in <module>
    if xwayland.create_xauth_entry() != 0:
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/78l48rcbzmjnwiv29mj2pz3s6rbgyk73-xwayland-run-0.0.2/lib/python3.11/site-packages/wlheadless/xwayland.py", line 108, in create_xauth_entry
    with subprocess.Popen(xauth_command_line, stdin = subprocess.PIPE) as proc:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/subprocess.py", line 1026, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/subprocess.py", line 1950, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'xauth'
```
It might need to be wrapped with `xorg.xauth`
