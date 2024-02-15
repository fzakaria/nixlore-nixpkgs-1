From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable MS-compatible secure boot with OVMF
Date: Thu, 15 Feb 2024 13:57:00 +0000
Message-ID: <284874.r1882809918@nixpkgs.nixlore.dev>
In-Reply-To: <284874@nixpkgs.nixlore.dev>
References: <284874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284874#pullrequestreview-1882809918
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably should rebase on master and test this again. When I applied this PR to master (or unstable or 23.11) it fails to build with:
```
Traceback (most recent call last):
  File "/build/debian/edk2-vars-generator.py", line 122, in <module>
    child = pexpect.spawn(' '.join(q.command))
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kbv6vkfrvwgjdgafxcbi0aygf42f8ws1-python3.11-pexpect-4.9.0/lib/python3.11/site-packages/pexpect/pty_spawn.py", line 205, in __init__
    self._spawn(command, args, preexec_fn, dimensions)
  File "/nix/store/kbv6vkfrvwgjdgafxcbi0aygf42f8ws1-python3.11-pexpect-4.9.0/lib/python3.11/site-packages/pexpect/pty_spawn.py", line 276, in _spawn
    raise ExceptionPexpect('The command was not found or was not ' +
pexpect.exceptions.ExceptionPexpect: The command was not found or was not executable: qemu-system-x86_64.
/nix/store/yq9qag5ak3w15nhcqplnhxpny6295l36-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/vrh1nzv05aq7pp769gzskpnki7kmrn8x-OVMF-202311.drv' failed with exit code 1;
       last 10 log lines:
       > Traceback (most recent call last):
       >   File "/build/debian/edk2-vars-generator.py", line 122, in <module>
       >     child = pexpect.spawn(' '.join(q.command))
       >             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/kbv6vkfrvwgjdgafxcbi0aygf42f8ws1-python3.11-pexpect-4.9.0/lib/python3.11/site-packages/pexpect/pty_spawn.py", line 205, in __init__
       >     self._spawn(command, args, preexec_fn, dimensions)
       >   File "/nix/store/kbv6vkfrvwgjdgafxcbi0aygf42f8ws1-python3.11-pexpect-4.9.0/lib/python3.11/site-packages/pexpect/pty_spawn.py", line 276, in _spawn
       >     raise ExceptionPexpect('The command was not found or was not ' +
       > pexpect.exceptions.ExceptionPexpect: The command was not found or was not executable: qemu-system-x86_64.
       > /nix/store/yq9qag5ak3w15nhcqplnhxpny6295l36-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/vrh1nzv05aq7pp769gzskpnki7kmrn8x-OVMF-202311.drv'.
```
