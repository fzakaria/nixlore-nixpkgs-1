From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.holoviews: cleanup, skip failing test
Date: Mon, 21 Apr 2025 23:18:47 +0000
Message-ID: <400680.rc2053096587@nixpkgs.nixlore.dev>
In-Reply-To: <400680.rc2053094342@nixpkgs.nixlore.dev>
References: <400680@nixpkgs.nixlore.dev> <400680.rc2053094342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400680#discussion_r2053096587
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/holoviews/default.nix b/pkgs/development/python-modules/holoviews/default.nix
> @@ -70,12 +69,16 @@ buildPythonPackage rec {
>      "test_server_dynamicmap_with_dims"
>      "test_server_dynamicmap_with_stream"
>      "test_server_dynamicmap_with_stream_dims"
> +
> +    # ModuleNotFoundError: No module named 'param'

It fails in a `CalledProcessError`:
```
>               raise CalledProcessError(retcode, process.args,
                                         output=stdout, stderr=stderr)
E               subprocess.CalledProcessError: Command '['/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/bin/python3.12', '-c', 'import sys\nimport holoviews as hv\n\nblocklist = {"panel", "IPython", "datashader", "ibis"}\nmods = blocklist & set(sys.modules)\n\nif mods:\n    print(", ".join(mods), end="")\n']' returned non-zero exit status 1.

/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/lib/python3.12/subprocess.py:573: CalledProcessError
----------------------------- Captured stderr call -----------------------------
Traceback (most recent call last):
  File "<string>", line 2, in <module>
  File "/build/holoviews-1.20.2/holoviews/__init__.py", line 81, in <module>
    import param
ModuleNotFoundError: No module named 'param'
=========================== short test summary info ============================
FAILED holoviews/tests/util/test_init.py::test_no_blocklist_imports - subprocess.CalledProcessError: Command '['/nix/store/fqm9bqqlmaqqr02qbalm1b...
= 1 failed, 3310 passed, 561 skipped, 220 deselected, 2 xfailed in 165.21s (0:02:45) =
```
