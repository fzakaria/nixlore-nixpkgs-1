From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapPythonPrograms does not work on scripts
Date: Wed, 22 Nov 2023 14:29:59 +0000
Message-ID: <269198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269198
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If I want to wrap a bash script that calls for instance `python -m mypackage.main` I need to wrap this script so that it gets the right `PYTHONPATH`. Unfortunately, typing:
```
  postFixup = ''
    wrapPythonProgramsIn "$out/bin" "$out $pythonPath"
  '';
```
does not help. 

I saw [here](https://discourse.nixos.org/t/packaging-a-python-app-with-extra-scripts/14131) some attempts to use `wrapProgram` instead, but it is not trivial to properly populate `PYTHONPATH`, not even mentioning tricks about cross-compilation that are needed [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/wrap.sh). This might even need to change if, for instance, this PR is accepted https://github.com/NixOS/nixpkgs/pull/102613 

It would be nice to provide a clear solution to wrap scripts. Ideally, one could also set an option to automatically wrap scripts configured in `setup.py`, helping with issues like https://discourse.nixos.org/t/broken-python-path-in-custom-python-package/35859

For instance, I came up with something like:
```
  postFixup = ''
    wrapProgram "$out/bin/mssql-cli" \
      --prefix PYTHONPATH : "$PYTHONPATH" \
      --prefix PATH : "${python311}/bin"
  '';
```
but I don't know how resilient this is, for instance if it will deal correctly with cross-compiling etc.

### Notify maintainers

@FRidh since you seem to work on related topics

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269198
