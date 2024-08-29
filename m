From: "akesson" <akesson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DVC: No module named 'google.auth'
Date: Thu, 29 Aug 2024 09:52:22 +0000
Message-ID: <338146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338146
X-GitHub-Login: akesson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After adding
```nix
buildInputs = [
   (dvc.override { enableGoogle = true; })
   # ... 
]
```
to my `flake.nix` and loading it with `nix develop`

it works fine, except for:
`dvc push` which returns with:
> unexpected error - No module named 'google.auth'

### Steps To Reproduce
See above

### Expected behavior
It should be able to load the google.auth module (well, it should work...)

### Additional context

I don't know much about Nix, but from what I can see [dvc-gs](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/development/python-modules/dvc-gs/default.nix) uses [gcsfs](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/development/python-modules/gcsfs/default.nix) which uses google-auth.

What stands out to me is that **gcsfs** sets `propagatedBuildInputs` to include `google-auth` and **dvc-gs** set it to include `gcsfs` but **dvc** doesn't set it at all. I don't know if that is important or not...

Output of dvc push -v
<pre>
024-08-29 11:32:00,539 DEBUG: v3.54.1, CPython 3.12.4 on macOS-14.6.1-arm64-arm-64bit
2024-08-29 11:32:00,539 DEBUG: command: /nix/store/x8hrn3qa32v37wn7jg4b7lzbh3d4q2n7-python3.12-dvc-3.54.1/bin/dvc push -v
2024-08-29 11:32:01,302 ERROR: unexpected error - No module named 'google.auth'
Traceback (most recent call last):
  File "/nix/store/x8hrn3qa32v37wn7jg4b7lzbh3d4q2n7-python3.12-dvc-3.54.1/lib/python3.12/site-packages/dvc/cli/__init__.py", line 211, in main
    ret = cmd.do_run()
          ^^^^^^^^^^^^
  File "/nix/store/x8hrn3qa32v37wn7jg4b7lzbh3d4q2n7-python3.12-dvc-3.54.1/lib/python3.12/site-packages/dvc/cli/command.py", line 27, in do_run
    return self.run()
           ^^^^^^^^^^
  File "/nix/store/x8hrn3qa32v37wn7jg4b7lzbh3d4q2n7-python3.12-dvc-3.54.1/lib/python3.12/site-packages/dvc/commands/data_sync.py", line 64, in run
    processed_files_count = self.repo.push(
                            ^^^^^^^^^^^^^^^
  File "/nix/store/x8hrn3qa32v37wn7jg4b7lzbh3d4q2n7-python3.12-dvc-3.54.1/lib/python3.12/site-packages/dvc/repo/__init__.py", line 58, in wrapper
    return f(repo, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/x8hrn3qa32v37wn7jg4b7lzbh3d4q2n7-python3.12-dvc-3.54.1/lib/python3.12/site-packages/dvc/repo/push.py", line 92, in push
    _remote = self.cloud.get_remote(name=remote)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/x8hrn3qa32v37wn7jg4b7lzbh3d4q2n7-python3.12-dvc-3.54.1/lib/python3.12/site-packages/dvc/data_cloud.py", line 92, in get_remote
    cls, config, fs_path = get_cloud_fs(self.repo.config, name=name)
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/x8hrn3qa32v37wn7jg4b7lzbh3d4q2n7-python3.12-dvc-3.54.1/lib/python3.12/site-packages/dvc/fs/__init__.py", line 167, in get_cloud_fs
    extras = cls._get_kwargs_from_urls(url)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/azq2r0n0bri6b44an6zb7bfil05msybf-python3.12-dvc-gs-3.0.1/lib/python3.12/site-packages/dvc_gs/__init__.py", line 90, in _get_kwargs_from_urls
    from gcsfs import GCSFileSystem
  File "/nix/store/dfa0mv20v9i7a4vqbr5mljyf32li15ps-python3.12-gcsfs-2024.2.0/lib/python3.12/site-packages/gcsfs/__init__.py", line 5, in <module>
    from .core import GCSFileSystem
  File "/nix/store/dfa0mv20v9i7a4vqbr5mljyf32li15ps-python3.12-gcsfs-2024.2.0/lib/python3.12/site-packages/gcsfs/core.py", line 25, in <module>
    from .checkers import get_consistency_checker
  File "/nix/store/dfa0mv20v9i7a4vqbr5mljyf32li15ps-python3.12-gcsfs-2024.2.0/lib/python3.12/site-packages/gcsfs/checkers.py", line 6, in <module>
    from .retry import ChecksumError
  File "/nix/store/dfa0mv20v9i7a4vqbr5mljyf32li15ps-python3.12-gcsfs-2024.2.0/lib/python3.12/site-packages/gcsfs/retry.py", line 7, in <module>
    import google.auth.exceptions
ModuleNotFoundError: No module named 'google.auth'

2024-08-29 11:32:01,328 DEBUG: Version info for developers:
DVC version: 3.54.1
-------------------
Platform: Python 3.12.4 on macOS-14.6.1-arm64-arm-64bit
Subprojects:
        dvc_data = 3.16.5
        dvc_objects = 5.1.0
        dvc_render = 1.0.2
        dvc_task = 0.4.0
        scmrepo = 3.3.7
Supports:
        gs (gcsfs = 2024.2.0),
        http (aiohttp = 3.10.2, aiohttp-retry = 2.8.3),
        https (aiohttp = 3.10.2, aiohttp-retry = 2.8.3)
Config:
        Global: /Users/hakesson/Library/Application Support/dvc
        System: /Library/Application Support/dvc
Cache types: reflink, hardlink, symlink
Cache directory: apfs on /dev/disk3s1s1
Caches: local
Remotes: gs
Workspace directory: apfs on /dev/disk3s1s1
Repo: dvc, git
Repo.site_cache_dir: /Library/Caches/dvc/repo/0c097259c25324814e8f324c880871d4

</pre>

### Notify maintainers

@fabaff @CMCDragonkai

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.23.3`
 - nixpkgs: `/nix/store/h1v7aq3k9wy0i5l53cirm7kka7fsipji-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338146
