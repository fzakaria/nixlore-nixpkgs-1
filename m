From: "maxxieb" <maxxieb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: awscli2
Date: Mon, 20 Nov 2023 15:24:51 +0000
Message-ID: <268737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268737
X-GitHub-Login: maxxieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. run `nix run nixpkgs#awscli2` 

### Build log

```
error:
       … while evaluating the attribute 'drvPath'

         at /nix/store/00haf0fr1410xvgcqpcy6f5dahaqcv28-source/lib/customisation.nix:249:7:

          248|     in commonAttrs // {
          249|       drvPath = assert condition; drv.drvPath;
             |       ^
          250|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: assertion '((pyproject != null) -> (format == null))' failed

       at /nix/store/00haf0fr1410xvgcqpcy6f5dahaqcv28-source/pkgs/development/interpreters/python/mk-python-derivation.nix:110:1:

          109|
          110| assert (pyproject != null) -> (format == null);
             | ^
          111|
```

### Additional context

Here's my `flake.lock`:

```
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1700444282,
        "narHash": "sha256-s/+tgT+Iz0LZO+nBvSms+xsMqvHt2LqYniG9r+CYyJc=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "3f21a22b5aafefa1845dec6f4a378a8f53d8681c",
        "type": "github"
      },
      "original": {
        "id": "nixpkgs",
        "type": "indirect"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```

### Notify maintainers

@bhipple @davegallant @bryanasdev000 @devusb @anthonyroussel 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/8ckiaa7f3lzzb6mqvr32kavbmwf8s8fg-nix-info
copying path '/nix/store/8ckiaa7f3lzzb6mqvr32kavbmwf8s8fg-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61, NixOS, 23.11 (Tapir), 23.11.20231120.3f21a22`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268737
