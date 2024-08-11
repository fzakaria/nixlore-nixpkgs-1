From: "firecat53" <firecat53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lubelogger runs but several features (image & document uploads, authentication, etc.) are non-functional
Date: Sun, 11 Aug 2024 17:13:08 +0000
Message-ID: <333954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333954
X-GitHub-Login: firecat53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Lubelogger is unable to use authentication, image or document uploads, or translations due to those directories being unable to be created in the  `/nix/store/<hash>-lubelogger-1.3.5/lib/lubelogger/wwwroot` directory. (as it's part of the Nix Store)
```
System.IO.IOException: Read-only file system : '/nix/store/qg3ybjq5xbgwpaff3jmry05f423a34f3-lubelogger-1.3.5/lib/lubelogger/wwwroot/temp/'
```
### Steps To Reproduce

1. Start lubelogger
```
$ nix shell nixpkgs-unstable#lubelogger
$ CarCareTracker
```
2. Attempt to upload an image when adding a new vehicle or upload a document as part of a repair record. This triggers the above error.

### Expected behavior

Image and document uploads work correctly.

### Additional context

When the app is run using Docker/podman, the following volumes are mounted:
```
      - config:/App/config
      - data:/App/data
      - translations:/App/wwwroot/translations
      - documents:/App/wwwroot/documents
      - images:/App/wwwroot/images
      - temp:/App/wwwroot/temp
      - log:/App/log
      - keys:/root/.aspnet/DataProtection-Keys
```
The config and data directories will be created in the working directory from where the app is run. The other directories in wwwroot and /root/.aspnet cannot be created.

### Notify maintainers

@Samasaur1

### Metadata
(note: flakes enabled)
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.05 (Uakari), 24.05.20240810.a781ff3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/61502m9h1jl40j7sxbcyjdm6qi1k7x97-source`
```
Thank you!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333954
