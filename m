From: "lomenzel" <lomenzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: luanti: null context when constructing CivetServer
Date: Thu, 20 Feb 2025 15:08:25 +0000
Message-ID: <383670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383670
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)
- Stable (24.11)
- Old stable (24.05)

### Describe the bug

The luanti client is working. but if i check the box for hosting a server for that world it fails with:
```
Some exception: "null context when constructing CivetServer. Possible problem binding to port."
```




### Steps to reproduce

start a luanti server with --port 30001
start a second luanti server with --port 30002

### Expected behaviour

2 running luanti servers

### Relevant log output


i tried to execute the server from the command line 

```console                  
2025-02-20 14:31:55: [Main]: Using game specified by --gameid on the command line
2025-02-20 14:31:56: ERROR[Main]: An unhandled exception occurred: "null context when constructing CivetServer. Possible problem binding to port."
2025-02-20 14:31:56: ERROR[Main]: In thread 7fcc56ab2000:
2025-02-20 14:31:56: ERROR[Main]: /build/source/src/main.cpp:276: int main(int, char**): A fatal error occurred: "null context when constructing CivetServer. Possible problem binding to port."
[1]    293053 abort (core dumped)  luanti --server --world ./ --gameid mineclone2
```

### Additional context

if tcp port 30000 is in use. no luanti server can be started. even if trying to use a different port

### System metadata

leonard@laptop: /home/leonard  
➜   nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/lzrs17sc8bhi87nb1y1q1bas73j6q10y-stdenv-linux
copying path '/nix/store/lzrs17sc8bhi87nb1y1q1bas73j6q10y-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 24.11 (Vicuna), 24.11.20250219.36864ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(leonard): `""`
 - channels(root): `"nixos-23.11, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/snhf9248vvhvaz8sfjsn9n1h2wlhv4f8-source`

leonard@laptop: /home/leonard  
➜   

i use a flake setup so the channels do not have any effect

### Notify maintainers

---

@fpletz @fgaz @06kellyjac 

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc


EDIT: steps to reproduce including a second server

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383670
