From: "UnclePsymon" <UnclePsymon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pinokio can not install dependencies unless conda is installed separately
Date: Tue, 20 Aug 2024 15:38:49 +0000
Message-ID: <336095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336095
X-GitHub-Login: UnclePsymon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I don't know if this is intended or not, but Pinoko can not install dependencies like `conda`, `git` or `zip` unless `conda` is installed separately inside a `nix-shell`. The installation will be shown as completed, but several dependencies are still missing after the installation, so my program (ComfyUI) can not launch. Reinstalling the dependencies does not work either. This also happens with the Appimage provided by the Pinokio developers.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Pinokio
2. Download ComfyUI ( also other programs could not be installed) from the "Discover" page
3. Click "Install" to install the dependencies

### Expected behavior
It should just work out of the box without a seperate installation of `conda`

### Additional context
Output from Pinokio:
```
PREFIX=/home/simon/pinokio/bin/miniconda
<<PINOKIO SHELL>> eval "$(conda shell.bash hook)" && conda deactivate && conda deactivate && conda deactivate && conda activate base && conda config --add create_default_packages python=3.10 && conda update -y --all && conda remove -y libarchive && conda install -y -c conInstall finished
rm installer.sh
da-forge libarchive && conda install -y -c conda-forge pip brotli brotlipy
success
<<PINOKIO SHELL>> eval "$(conda shell.bash hook)" && conda deactivate && conda deactivate && conda deactivate && conda activate base && conda install -y -c conda-forge git git-lfs
bash: conda: command not found
<<PINOKIO SHELL>> eval "$(conda shell.bash hook)" && conda deactivate && conda deactivate && conda deactivate && conda activate base && conda install -y -c conda-forge p7zip
bash: conda: command not found
<<PINOKIO SHELL>> eval "$(conda shell.bash hook)" && conda deactivate && conda deactivate && conda deactivate && conda activate base && conda install nodejs ffmpeg -y -c conda-forge
bash: conda: command not found
bash: conda: command not found
<<PINOKIO SHELL>> eval "$(conda shell.bash hook)" && conda deactivate && conda deactivate && conda deactivate && conda activate base && git clone https://github.com/pinokiocomputer/python py
bash: conda: command not found
<<PINOKIO SHELL>> eval "$(conda shell.bash hook)" && conda deactivate && conda deactivate && conda deactivate && conda activate base && pip install -r requirements.txt
bash: conda: command not found
<<PINOKIO SHELL>> eval "$(conda shell.bash hook)" && conda deactivate && conda deactivate && conda deactivate && conda activate base && conda install -y cudnn -c conda-forge
bash: conda: command not found
<<PINOKIO SHELL>> eval "$(conda shell.bash hook)" && conda deactivate && conda deactivate && conda deactivate && conda activate base && conda install -y cuda -c nvidia/label/cuda-12.1.0
bash: conda: command not found
bash: conda: command not found
<<PINOKIO SHELL>> <<PINOKIO SHELL>> eval "$(conda shell.bash hook)" && conda deactivate && conda deactivate && conda deactivate && conda activate base && conda install ffmpeg -y -c conda-forge
bash: conda: command not found
```
### Notify maintainers
@ByteSudoer

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.1-zen1, NixOS, 24.11 (Vicuna), 24.11.20240802.d049530`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(simon): `"nixos-23.05, nixpkgs-23.05, unstable"`
 - channels(root): `"home-manager, nixos-23.11, nixos-unstable, unstable"`
 - nixpkgs: `/nix/store/920a6ivyd50598z8djw9x3mr33gys0j5-source
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336095
