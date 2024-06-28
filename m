From: "Francesco149" <Francesco149@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RaySession fails to detect JACK when using pipewire jack compatibility
Date: Fri, 28 Jun 2024 17:04:03 +0000
Message-ID: <323195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323195
X-GitHub-Login: Francesco149
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
raysession is unable to see the jack audio server if using pipewire with jack compatibility. according to the developer of raysession it should just work https://github.com/Houston4444/RaySession/issues/230#issuecomment-2157622383

### Steps To Reproduce
Steps to reproduce the behavior:
1.  enable `services.pipewire.jack.enable`
2. install and run `raysession`.  it will say "JACK is not started !" in the top right
4. install and run `mpv`  with jack support `(pkgs.mpv-unwrapped.override { jackaudioSupport = true; })` and run with `mpv --ao=jack` and make it play anything with audio. it will work, unlike raysession

### Expected behavior
raysession should just detect pipewire posing as jack and work, just like mpv

### Additional context
I suspect raysession isn't picking up the LD_PRELOAD trick that redirects everything to pipewire. however, even when I manually run it with pw-jack it still doesn't work. even if I manually run `ray-daemon` with pw-jack and then `raysession` with pw-jack it still doesn't work

my current workaround is to enable `services.jack.jackd.enable` to run a full fat jack server and disabling `services.pipewire.jack.enable` , but that's not pure pipewire anymore

### Notify maintainers
@orivej 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.34, NixOS, 24.11 (Vicuna), 24.11.20240618.c00d587`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.0pre20240526_7de033d6`
 - nixpkgs: `/nix/store/pfqbxdicyksnqda6h5xv285sx7vamwzd-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323195
