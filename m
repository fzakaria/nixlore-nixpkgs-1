From: "RedEtherbloom" <RedEtherbloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: obs-backgroundremoval fails to build with CUDA enabled
Date: Sun, 18 Aug 2024 13:21:04 +0000
Message-ID: <335605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335605
X-GitHub-Login: RedEtherbloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Enable CUDA, CUDNN and unfree pacakges via
 ```                                                                                         
  nixpkgs.config = {
    allowUnfree = true;
    cudaSupport = true;
    cudnnSupport = true;
  };
```
2. Add CUDA-Toolkit and CUDNN to Sytem-Packages
```
cudaPackages.cudatoolkit
cudaPackages.cudnn
```
3. Add OBS and plugins to packages via
```
(pkgs.wrapOBS {
  plugins = with pkgs.obs-studio-plugins; [
    waveform
    wlrobs
    obs-backgroundremoval
    obs-pipewire-audio-capture
  ];
})
```

### Build log

https://gist.github.com/RedEtherbloom/f427920f2f37f779ebdab5943e254363

### Additional context

All other packages build normally.  
OBS builds normally if we remove obs-backgroundremoval  from the plugin list.

### Notify maintainers
@Zahrun 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.11 (Vicuna), 24.11.20240814.c3aa7b8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/sfycwi72zfjsspidinx56ajaiffpyh17-source`
```

(Channel output seems misleading, as we're running Nixos-unstable via flakes)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335605
