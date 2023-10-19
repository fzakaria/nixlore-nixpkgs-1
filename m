From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "stack smashing detected" since recent 23.05 upstream change when entering nix-shell with buildFHSUserEnv
Date: Thu, 19 Oct 2023 14:25:06 +0000
Message-ID: <262080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262080
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm on a flake-based system with NixOS 23.05 on a x86_64 machine.

I have a reproducible bug that came in very lately in NixOS 23.05 stable. When opening a nix-shell in a specific project, the nix-shell itself creates a  `pkgs.buildFHSUserEnv` with many inputs and end's up with the following error: 

![image](https://github.com/NixOS/nixpkgs/assets/5737016/4dc1d5ae-24f8-4813-8c1e-8deb96c423c0)


It's hard to create a minimal example and I can't provide you the original nix-shell as it relies on some company-internal Nix files.

I know that rev 5a237aecb57296f67276ac9ab296a41c23981f56 (nixos-23.05 branch) from October 7th works and the NixOS 23.05 branch head from October 18th doesn't work. I verified that the issue is not caused by the Linux kernel update from `6.5.5` to `6.5.7`. I think it's glibc or another very basic component.

I tried to do some kind of "manual bisecting" by going commit by commit through the log and build my NixOS system based on that nixpkgs version, but this failed as my system tried to build like everything from nixpkgs, i.e., all the derivations aren't cached (anymore).


### Steps To Reproduce


I'm sorry that I can't provide a real reproducer now due to the limitations mentioned above.

### Expected behavior
A normal nix-shell should open.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/5737016/4dc1d5ae-24f8-4813-8c1e-8deb96c423c0)


### Additional context
None.

### Notify maintainers

Not sure who is in charge as it is not clear what the problem is.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.58, NixOS, 23.05 (Stoat), 23.05.20231017.b5f8ec6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(pschuster): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/37yxpbic78zskxf2di9nbkf0673gjh1p-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262080
