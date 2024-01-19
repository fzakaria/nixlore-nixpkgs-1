From: "jonocodes" <jonocodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: WebGL broken in firefox-bin 121.0.1
Date: Fri, 19 Jan 2024 18:12:32 +0000
Message-ID: <282112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282112
X-GitHub-Login: jonocodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install firefox-bin (this provides 121.0.1)
2. Open firefox 
3. Visit https://get.webgl.org/
4. The site displays "Hmm. While your browser seems to support WebGL, it is disabled or unavailable."

See that this is not a problem in previous version

1. run /nix/store/bfqbibi6zycgk30cyliqlqcximn589i9-firefox-bin-121.0/bin/firefox
2. Repeat above steps
3. Site shows WebGL is supported.

### Expected behavior
The browser should support WebGL support

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

I think this broke between firefox-bin 121.0 and 121.0.1

This does not seem to be a problem if I install 'firefox' instead of 'firefox-bin'

I tried this in X and Wayland, tried adjusting various WebGL FF settings in about:config.
Also added to my config:
`hardware.opengl.enable = true;`
(though I did not need to since Chromium does not have this problem)

I thought this may be related:
https://www.mozilla.org/en-US/security/advisories/mfsa2023-56/#CVE-2023-6856

However, on my Mac, Firefox 121 has not WebGL problems.

**I used distrobox on my Nix desktop to install Firefox 121 in a Arch container. It did not have the WebGL issue.**


### Notify maintainers

@mweinelt 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.73, NixOS, 23.11 (Tapir), 23.11.20240117.8bf65f1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282112
