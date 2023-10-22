From: "seapat" <seapat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cudatext: "No Python 3 engine found"
Date: Sun, 22 Oct 2023 17:53:49 +0000
Message-ID: <262783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262783
X-GitHub-Login: seapat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cudatext does not have access to `libpython3.so`, hence multiple feature are not working (opening folders, installing plugins).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Cudatext
2. Open Cudatext
3. Notice the warning in the Console that no Python 3 engine was found.

### Expected behavior
On install, cudatext should have access to `libpython3.so` since that seems to be the intention according to the initial pull request #97063.

### Additional context
I looked at the packages definition, and it seems that the replace [in line 53](https://github.com/NixOS/nixpkgs/blob/8c5947252d0c0fbb00d240371b3def7437733549/pkgs/applications/editors/cudatext/default.nix#L53C9-L53C9) is not working anymore. 
The file upstream has changed since the initial pr and now does not contain "libpython3.so" anymore. [Here is the relevant part (I think) now.](https://github.com/Alexey-T/CudaText/blob/fbf4397ec1eff09b526bceed673a28b5e3e3df33/app/proc_globdata.pas#L1344) I guess that that is the cause of this.

### Notify maintainers
@sikmir

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7-xanmod1, NixOS, 23.05 (Stoat), 23.05.20231020.679cadf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262783
