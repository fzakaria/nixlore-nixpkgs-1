From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh-fzf-tab fails at startup
Date: Mon, 06 Nov 2023 23:10:25 +0000
Message-ID: <265955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265955
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I open zsh following message appears:
```
(anon):18: failed to load module `aloxaf/fzftab': /nix/store/whypqfa83z4bsn43n4byvmw80n4mg3r8-glibc-2.37-45/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/ncjss7pc4y3x9d0zx6k8ilsgcm81rz37-zsh-fzf-tab-unstable-2023-06-11/share/fzf-tab/modules/Src/aloxaf/fzftab.so)
(anon):zmodload:21: no such module aloxaf/fzftab
fzftab module needs to be rebuild, rebuild now?[Y/n]:
```
after confirming it fails with below error:
```
/nix/store/ncjss7pc4y3x9d0zx6k8ilsgcm81rz37-zsh-fzf-tab-unstable-2023-06-11/share/fzf-tab/modules ~
build-fzf-tab-module:10: no such file or directory: ./configure
make: command not found
~
The module building has failed. See the output above for details.
(anon):27: failed to load module `aloxaf/fzftab': /nix/store/whypqfa83z4bsn43n4byvmw80n4mg3r8-glibc-2.37-45/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/ncjss7pc4y3x9d0zx6k8ilsgcm81rz37-zsh-fzf-tab-unstable-2023-06-11/share/fzf-tab/modules/Src/aloxaf/fzftab.so)
```


### Steps To Reproduce
Here is link to my relevant part of my configuration: https://github.com/ghostbuster91/dot-files/blob/master/programs/zsh/default.nix#L34

Steps to reproduce the behavior:
1. update nixpkgs to the newer version
2. open new zsh session
3. observe the error

### Expected behavior
zsh-fzf-tab not fail during the initialization of zsh

### Additional context
The failure started to occur after updating nixpkgs from
```
-        "rev": "ace5093e36ab1e95cb9463863491bee90d5a4183",
+        "rev": "85f1ba3e51676fa8cc604a3d863d729026a6b8eb",
```
### Notify maintainers

@Vonfry

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                            23:58:15
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61, NixOS, 23.05 (Stoat), 23.05.20231105.aeefe20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - nixpkgs: `/nix/store/c8aplaf4cij0zr4bca19y1k2vi9qhslz-source`
```

notice that these nixpkgs likely refer to my main nixpkgs that follows nixos-stable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265955
