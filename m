From: "joser93" <joser93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docker socket location in /run/user?
Date: Sat, 04 Nov 2023 09:43:19 +0000
Message-ID: <265419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265419
X-GitHub-Login: joser93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know exactly how this happen, but it's an interesting thing to look up, maybe I mess up something that I shouldn't do.

For some reason, after trying to allow linger my personal user using `loginctl enable-linger`, the root user gets this message when trying use docker cli

```
Cannot connect to the Docker daemon at unix:///run/user/0/docker.sock. Is the docker daemon running?
```

But, the /var/run/docker.sock still available and works just fine

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.05 (Stoat), 23.05.4662.34bdaaf1f0b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Any clue on this and how to fix it? Is it a bug on docker package or loginctl side?

I tried to reproduce it also on a VM, but no sucess.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265419
