From: "Denperidge" <Denperidge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: deface: throws ModuleNotFoundError on 24.05
Date: Mon, 12 Aug 2024 16:00:49 +0000
Message-ID: <334173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334173
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to use deface, it will return the following
```bash
[nix-shell:~]$ deface * --keep-audio --thresh 0.1 --mask-scale 1.2
Traceback (most recent call last):
  File "/nix/store/yfmalbr28vinm0c5vl0k3vi5irv8bqpj-deface-1.4.0/bin/.deface-wrapped", line 6, in <module>
    from deface.deface import main
  File "/nix/store/yfmalbr28vinm0c5vl0k3vi5irv8bqpj-deface-1.4.0/lib/python3.11/site-packages/deface/deface.py", line 13, in <module>
    import imageio.plugins.ffmpeg
  File "/nix/store/bpn0wgpbskr1f9wzfw2y26pjf50m8zgq-python3.11-imageio-2.34.1/lib/python3.11/site-packages/imageio/plugins/ffmpeg.py", line 143, in <module>
    import imageio_ffmpeg
  File "/nix/store/9j4ql5is6nf340w280p42f43w34ixn24-python3.11-imageio-ffmpeg-0.4.9/lib/python3.11/site-packages/imageio_ffmpeg/__init__.py", line 7, in <module>
    from ._io import count_frames_and_secs, read_frames, write_frames
  File "/nix/store/9j4ql5is6nf340w280p42f43w34ixn24-python3.11-imageio-ffmpeg-0.4.9/lib/python3.11/site-packages/imageio_ffmpeg/_io.py", line 8, in <module>
    from ._parsing import LogCatcher, cvsecs, parse_ffmpeg_header
  File "/nix/store/9j4ql5is6nf340w280p42f43w34ixn24-python3.11-imageio-ffmpeg-0.4.9/lib/python3.11/site-packages/imageio_ffmpeg/_parsing.py", line 5, in <module>
    from ._utils import logger
  File "/nix/store/9j4ql5is6nf340w280p42f43w34ixn24-python3.11-imageio-ffmpeg-0.4.9/lib/python3.11/site-packages/imageio_ffmpeg/_utils.py", line 7, in <module>
    from pkg_resources import resource_filename
ModuleNotFoundError: No module named 'pkg_resources'
```
Unless `python312Packages.setuptools` is installed (e.g. this can be fixed by using `nix-shell -p deface python312Packages.setuptools`)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Ensure deface/python312Packages.setuptools are not installed beforehand
2. Run `nix-shell -p deface`
3. Run `deface video.mp4 --keep-audio --thresh 0.1 --mask-scale 1.2` on a video of choice
4. This should **not** work
5. Exit the shell
6. Run `nix-shell -p deface python312Packages.setuptools`
7. Repeat step 3
8. This **should** work

### Expected behavior

Deface working without extra dependencies

### Notify maintainers

@Lurkki14

### Metadata
```console
[cat@Wolf:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.675.805a384895c6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334173
