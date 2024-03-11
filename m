From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lesspipe: cross-compilation regressed
Date: Mon, 11 Mar 2024 17:48:40 +0000
Message-ID: <295072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295072
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

This is on nixos-unstable 3030f185:
```
> nix-build -A  pkgsCross.aarch64-multiplatform.lesspipe
...
Traceback (most recent call last):
  File "/nix/store/3ny4ai6x7warnq39hpspqjxxcfv2ibgs-resholve-0.9.1/bin/.resholve-wrapped", line 4748, in <module>
    sys.exit(punshow())
  File "/nix/store/3ny4ai6x7warnq39hpspqjxxcfv2ibgs-resholve-0.9.1/bin/.resholve-wrapped", line 947, in punshow
    resolve_cmdlikes()
  File "/nix/store/3ny4ai6x7warnq39hpspqjxxcfv2ibgs-resholve-0.9.1/bin/.resholve-wrapped", line 3119, in resolve_cmdlikes
    cmdlike.resolve()
  File "/nix/store/3ny4ai6x7warnq39hpspqjxxcfv2ibgs-resholve-0.9.1/bin/.resholve-wrapped", line 3091, in resolve
    self._resolve_invocations(solution)
  File "/nix/store/3ny4ai6x7warnq39hpspqjxxcfv2ibgs-resholve-0.9.1/bin/.resholve-wrapped", line 3050, in _resolve_invocat
ions
    source.look_for_external_sub_execution(self.name, invocation)
  File "/nix/store/3ny4ai6x7warnq39hpspqjxxcfv2ibgs-resholve-0.9.1/bin/.resholve-wrapped", line 4046, in look_for_externa
l_sub_execution
    if handler(parsed, invocation):
  File "/nix/store/3ny4ai6x7warnq39hpspqjxxcfv2ibgs-resholve-0.9.1/bin/.resholve-wrapped", line 3717, in handle_external_
sed
    if self._find_sed_e_cmd(first):
  File "/nix/store/3ny4ai6x7warnq39hpspqjxxcfv2ibgs-resholve-0.9.1/bin/.resholve-wrapped", line 3659, in _find_sed_e_cmd
    close_fds=True,
  File "/nix/store/mxwqwa270lp03z996zz6s6vy23cp67di-python-2.7.18.7/lib/python2.7/subprocess.py", line 394, in __init__
    errread, errwrite)
  File "/nix/store/mxwqwa270lp03z996zz6s6vy23cp67di-python-2.7.18.7/lib/python2.7/subprocess.py", line 1046, in _execute_
child
    child_exception = pickle.loads(data)
  File "/nix/store/mxwqwa270lp03z996zz6s6vy23cp67di-python-2.7.18.7/lib/python2.7/pickle.py", line 1388, in loads
    return Unpickler(file).load()
  File "/nix/store/mxwqwa270lp03z996zz6s6vy23cp67di-python-2.7.18.7/lib/python2.7/pickle.py", line 864, in load
    dispatch[key](self)
  File "/nix/store/mxwqwa270lp03z996zz6s6vy23cp67di-python-2.7.18.7/lib/python2.7/pickle.py", line 977, in load_string
    self.append(rep.decode("string-escape"))
  File "/nix/store/mxwqwa270lp03z996zz6s6vy23cp67di-python-2.7.18.7/lib/python2.7/encodings/__init__.py", line 100, in se
arch_function
    level=0)
TypeError: _oildev_import() got an unexpected keyword argument 'fromlist'
/nix/store/4jq69bbd4fmb7gi48qbpx005ly6vgbvf-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a
function context
error: builder for '/nix/store/khs61hf5q34vfbqlffdyn1lrnhcxlmxc-lesspipe-aarch64-unknown-linux-gnu-2.11.drv' failed with
exit code 1;
```
IDK why the log is truncated in the web view, it looks fine in markdown. idgi.
```
TypeError: _oildev_import() got an unexpected keyword argument 'fromlist'
```
### Build log
```
log here if short otherwise a link to a gist
```
### Additional context

cc: @abathur

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295072
