From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yewtube: runtime failure
Date: Sat, 13 Jul 2024 16:53:04 +0000
Message-ID: <326862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326862
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
Traceback (most recent call last):
  File "/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
    self.run()
  File "/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/python3.12/threading.py", line 1010, in run
    self._target(*self._args, **self._kwargs)
  File "/nix/store/qr6xq92s3yill44gxj2wabcdfp9ir0l8-yewtube-2.10.5/lib/python3.12/site-packages/mps_youtube/streams.py", line 196, in _preload
    get_size(ytid, stream['url'], preloading=True)
                   ~~~~~~^^^^^^^
TypeError: 'NoneType' object is not subscriptable
```
when selecting a video

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `yt`
2. search for a video (`/searchstring`)
3. type in 1 and press enter

### Expected behavior
no error

### Screenshots
n/a

### Additional context
seems related to the python 3.12 changes, but I didn't bisect

### Notify maintainers

@fgaz @k0ral

### Metadata
tested on current master (4c68bf5473a8e87ffd94322cc3e79a449311325b)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326862
