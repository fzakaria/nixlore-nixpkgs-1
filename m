From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.eventlet: 0.33.3 -> 0.35.2
Date: Wed, 28 Feb 2024 13:00:12 +0000
Message-ID: <290272.r1906211326@nixpkgs.nixlore.dev>
In-Reply-To: <290272@nixpkgs.nixlore.dev>
References: <290272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290272#pullrequestreview-1906211326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

ofborg fails...
```

=================================== FAILURES ===================================
_________________________ test_fork_after_monkey_patch _________________________
    def test_fork_after_monkey_patch():
>       tests.run_isolated('patcher_fork_after_monkey_patch.py')
tests/patcher_test.py:517: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/__init__.py:365: in run_isolated
    run_python(prefix + path, **kwargs)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
path = '/build/source/tests/isolated/patcher_fork_after_monkey_patch.py'
env = None, args = None, timeout = 10, pythonpath_extend = None
expect_pass = True
    def run_python(path, env=None, args=None, timeout=None, pythonpath_extend=None, expect_pass=False):
        new_argv = [sys.executable]
        new_env = os.environ.copy()
        new_env.setdefault('eventlet_test_in_progress', 'yes')
        src_dir = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
        if path:
            path = os.path.abspath(path)
            new_argv.append(path)
            new_env['PYTHONPATH'] = os.pathsep.join(sys.path + [src_dir])
        if env:
            new_env.update(env)
        if pythonpath_extend:
            new_path = [p for p in new_env.get('PYTHONPATH', '').split(os.pathsep) if p]
            new_path.extend(
                p if os.path.isabs(p) else os.path.join(src_dir, p) for p in pythonpath_extend
            )
            new_env['PYTHONPATH'] = os.pathsep.join(new_path)
        if args:
            new_argv.extend(args)
        p = subprocess.Popen(
            new_argv,
            env=new_env,
            stderr=subprocess.STDOUT,
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
        )
        if timeout is None:
            timeout = 10
        try:
            output, _ = p.communicate(timeout=timeout)
        except subprocess.TimeoutExpired:
            p.kill()
            output, _ = p.communicate(timeout=timeout)
            if expect_pass:
                sys.stderr.write('Program {} output:\n---\n{}\n---\n'.format(path, output.decode()))
                assert False, 'timed out'
            return '{}\nFAIL - timed out'.format(output).encode()
    
        if expect_pass:
            if output.startswith(b'skip'):
                parts = output.rstrip().split(b':', 1)
                skip_args = []
                if len(parts) > 1:
                    skip_args.append(parts[1])
                raise SkipTest(*skip_args)
            lines = output.splitlines()
            ok = lines[-1].rstrip() == b'pass'
            if not ok or len(lines) > 1:
                sys.stderr.write('Program {} output:\n---\n{}\n---\n'.format(path, output.decode()))
>           assert ok, 'Expected single line "pass" in stdout'
E           AssertionError: Expected single line "pass" in stdout
tests/__init__.py:358: AssertionError
----------------------------- Captured stderr call -----------------------------
Program /build/source/tests/isolated/patcher_fork_after_monkey_patch.py output:
---
Traceback (most recent call last):
  File "/build/source/tests/isolated/patcher_fork_after_monkey_patch.py", line 48, in <module>
    check(2, threading, 'post-fork patched')
  File "/build/source/tests/isolated/patcher_fork_after_monkey_patch.py", line 7, in check
    assert len(mod._active) == n, 'Expected {} {} threads, got {}'.format(n, tag, mod._active)
           ^^^^^^^^^^^^^^^^^^^^^
AssertionError: Expected 2 post-fork patched threads, got {140737352742720: <_MainThread(MainThread, started 140737352742720)>}
```
