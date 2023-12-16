From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Paths of venv are wrong
Date: Sat, 16 Dec 2023 12:31:39 +0000
Message-ID: <274714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274714
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```bash
#!/build/old_out/home/actions/venv/bin/python
```
this is the python venv pip path when doing a virtual environment in `extraCommands`.
This is what gets baked as the image in the venv by streamLayeredImage.
```
drwxr-xr-x 2 actions actions 4.0K Jan  1  1980 .
drwxr-xr-x 4 actions actions 4.0K Jan  1  1980 ..
-rw-r--r-- 1 actions actions 2.2K Jan  1  1980 activate
-rw-r--r-- 1 actions actions 1.5K Jan  1  1980 activate.csh
-rw-r--r-- 1 actions actions 3.0K Jan  1  1980 activate.fish
-rw-r--r-- 1 actions actions 2.7K Jan  1  1980 activate.nu
-rw-r--r-- 1 actions actions 1.7K Jan  1  1980 activate.ps1
-rw-r--r-- 1 actions actions 1.4K Jan  1  1980 activate_this.py
-rwxr-xr-x 1 actions actions  248 Jan  1  1980 pip
-rwxr-xr-x 1 actions actions  248 Jan  1  1980 pip-3.11
-rwxr-xr-x 1 actions actions  248 Jan  1  1980 pip3
-rwxr-xr-x 1 actions actions  248 Jan  1  1980 pip3.11
lrwxrwxrwx 1 actions actions   73 Jan  1  1980 python -> /nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3.11
lrwxrwxrwx 1 actions actions    6 Jan  1  1980 python3 -> python
lrwxrwxrwx 1 actions actions    6 Jan  1  1980 python3.11 -> python
-rwxr-xr-x 1 actions actions  235 Jan  1  1980 wheel
-rwxr-xr-x 1 actions actions  235 Jan  1  1980 wheel-3.11
-rwxr-xr-x 1 actions actions  235 Jan  1  1980 wheel3
-rwxr-xr-x 1 actions actions  235 Jan  1  1980 wheel3.11
```
and python is not at that location.

### Steps To Reproduce
Steps to reproduce the behavior:
1. run python -m venv venv | virtualenv venv
2. run pip in the image

### Expected behavior
pip should point to a different python path in the hash.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/274714
