From: "ptdewey" <ptdewey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 404 Error using `vimPluginsUpdater` due to `andsild/peskcolor.vim`
Date: Fri, 23 Aug 2024 20:21:33 +0000
Message-ID: <336856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336856
X-GitHub-Login: ptdewey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to use the vimPluginsUpdater to update `generated.nix`, a 404 error occurs when fetching plugins.
This error occurs from attempting to fetch from the link [https://github.com/andsild/peskcolor.vim](https://github.com/andsild/peskcolor.vim), which no longer appears to exist on GitHub.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p vimPluginsUpdater --run vim-plugins-updater

### Expected behavior
Expected `generated.nix` to be updated without error.

### Additional context

Full trace:
```
nix-shell -p vimPluginsUpdater --run vim-plugins-updater
path is '/nix/store/15mcxy6nsyalafifmhg1h20jm6i2h914-06bb771690bc9df0763d14769b779062d8f12bc5.tar.gz'
Prefetching
HTTP Error 404: Not Found, Retrying in 3 seconds...
HTTP Error 404: Not Found, Retrying in 6 seconds...
HTTP Error 404: Not Found, Retrying in 12 seconds...
1482 plugins were checked, 1 plugin(s) could not be downloaded:

PluginDesc(repo=Repo(peskcolor.vim, https://github.com/andsild/peskcolor.vim/), branch='', alias=''): HTTP Error 404: Not Found
Traceback (most recent call last):
  File "/nix/store/w83lg4nh2kh6bvb2gc12yqndmrw0i1ix-vim-plugins-updater-0.1/lib/pluginupdate.py", line 724, in prefetch
    plugin, redirect = prefetch_plugin(pluginDesc, cache)
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/w83lg4nh2kh6bvb2gc12yqndmrw0i1ix-vim-plugins-updater-0.1/lib/pluginupdate.py", line 597, in prefetch_plugin
    commit, date = repo.latest_commit()
                   ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/w83lg4nh2kh6bvb2gc12yqndmrw0i1ix-vim-plugins-updater-0.1/lib/pluginupdate.py", line 76, in f_retry
    return f(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^
  File "/nix/store/w83lg4nh2kh6bvb2gc12yqndmrw0i1ix-vim-plugins-updater-0.1/lib/pluginupdate.py", line 193, in latest_commit
    with urllib.request.urlopen(commit_req, timeout=10) as req:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3v2ch16fkl50i85n05h5ckss8pxx6836-python3-3.11.8/lib/python3.11/urllib/request.py", line 216, in urlopen
    return opener.open(url, data, timeout)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3v2ch16fkl50i85n05h5ckss8pxx6836-python3-3.11.8/lib/python3.11/urllib/request.py", line 525, in open
    response = meth(req, response)
               ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3v2ch16fkl50i85n05h5ckss8pxx6836-python3-3.11.8/lib/python3.11/urllib/request.py", line 634, in http_response
    response = self.parent.error(
               ^^^^^^^^^^^^^^^^^^
  File "/nix/store/3v2ch16fkl50i85n05h5ckss8pxx6836-python3-3.11.8/lib/python3.11/urllib/request.py", line 563, in error
    return self._call_chain(*args)
           ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3v2ch16fkl50i85n05h5ckss8pxx6836-python3-3.11.8/lib/python3.11/urllib/request.py", line 496, in _call_chain
    result = func(*args)
             ^^^^^^^^^^^
  File "/nix/store/3v2ch16fkl50i85n05h5ckss8pxx6836-python3-3.11.8/lib/python3.11/urllib/request.py", line 643, in http_error_default
    raise HTTPError(req.full_url, code, msg, hdrs, fp)
urllib.error.HTTPError: HTTP Error 404: Not Found
```
### Notify maintainers

### Metadata
```console
nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/imd120fan53pgy6qi6kra0q15v5kn6dn-nix-info
copying path '/nix/store/imd120fan53pgy6qi6kra0q15v5kn6dn-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.153.1-microsoft-standard-WSL2, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336856
