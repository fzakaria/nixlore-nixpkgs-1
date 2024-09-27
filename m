From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tailscaled: missing runtime dependency `su`
Date: Fri, 27 Sep 2024 05:00:42 +0000
Message-ID: <344803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344803
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem
https://github.com/NixOS/nixpkgs/blob/30439d93eb8b19861ccbe3e581abf97bdc91b093/pkgs/by-name/ta/tailscalesd/package.nix

The newer `tailscale drive` command has a dependency on `su` as can be observed with `journalctl -u tailscaled`:
```cmd
  Sep 27 06:36:47 elitebook tailscaled[1328]: can't find su command: exec: "su": executable file not found in $PATH
  Sep 27 06:36:47 elitebook tailscaled[1328]: user server /nix/store/gq0q640pl49hla6l00ny0r3fif5bj3x3-tailscale-1.74.0/bin/.tailscaled-wrapped stopped with error "System administrator" is root, will try again in 16ms
```

In tailscale the relevant code is at https://github.com/tailscale/tailscale/blob/cab2e6ea677865f50e3ccfb526603d9f36c9dce8/drive/driveimpl/remote_impl.go#L418

An issue of another NixOS user on tailscale might get solved by this too: https://github.com/tailscale/tailscale/issues/13285

I would make a PR, but I believe that `su` is a bit special and requires extra care, so I'd like to get a second opinion first.

### Maintainer
@SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344803
