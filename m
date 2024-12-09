From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package openstackclient-full should include pysocks
Date: Mon, 09 Dec 2024 17:09:27 +0000
Message-ID: <363644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363644
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Since I'm apparently unable to divine the correct incantation to do this on my own as an overlay:

https://discourse.nixos.org/t/having-trouble-overriding-python-dependencies/57104

I'm requesting that the pysocks module be included in the openstackclient-full package to allow for working SOCKS proxy support while using openstackclient-full.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install package openstackclient-full.
2. `export ALL_PROXY=socks5h://localhost:8081`
3. Run any openstack command and receive the following error:

```
% openstack token issue
Failed to discover available identity versions when contacting https://${redacted_host}/v3. Attempting to parse version from URL.
Unexpected exception for https://${redacted_host}/v3/auth/tokens: Missing dependencies for SOCKS support.
```

## Expected behavior

SOCKS support should be available and working.

## Metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 25.05 (Warbler), 25.05.20241205.d0797a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/nr5nl3zwzl02x3rnikjbry3s5xy7bm1d-source`
```

## Notify maintainers

@SuperSandro2000 @anthonyroussel @Vinetos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363644
