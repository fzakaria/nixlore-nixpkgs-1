From: "Soliprem" <Soliprem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.duckduckgo-search
Date: Sun, 09 Feb 2025 13:48:45 +0000
Message-ID: <380636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380636
X-GitHub-Login: Soliprem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

I reached the bug with:
```
_: {
  services.open-webui = {
    enable = true;
    environment = {
      OLLAMA_API_BASE_URL = "http://127.0.0.1:11434";
    };
  };
}
```

This pulls the broken package and results in the build failure

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/288087563

### Relevant log output

```console
┏━ 1 Errors:
┃ error: builder for '/nix/store/zxvcqqb01ilrwb1k75karm58jz70bbva-python3.12-duckduckgo-search-7.2.1.drv' failed with exit code 1;
┃        last 25 log lines:
┃        > running install_scripts
┃        > creating build/bdist.linux-x86_64/wheel/duckduckgo_search-7.2.1.dist-info/WHEEL
┃        > creating '/build/source/dist/.tmp-_fbt885t/duckduckgo_search-7.2.1-py3-none-any.whl' and adding 'build/bdist.linux-x86_6…
┃        > adding 'duckduckgo_search/__init__.py'
┃        > adding 'duckduckgo_search/__main__.py'
┃        > adding 'duckduckgo_search/cli.py'
┃        > adding 'duckduckgo_search/duckduckgo_search.py'
┃        > adding 'duckduckgo_search/exceptions.py'
┃        > adding 'duckduckgo_search/py.typed'
┃        > adding 'duckduckgo_search/utils.py'
┃        > adding 'duckduckgo_search/version.py'
┃        > adding 'duckduckgo_search-7.2.1.dist-info/LICENSE.md'
┃        > adding 'duckduckgo_search-7.2.1.dist-info/METADATA'
┃        > adding 'duckduckgo_search-7.2.1.dist-info/WHEEL'
┃        > adding 'duckduckgo_search-7.2.1.dist-info/entry_points.txt'
┃        > adding 'duckduckgo_search-7.2.1.dist-info/top_level.txt'
┃        > adding 'duckduckgo_search-7.2.1.dist-info/RECORD'
┃        > removing build/bdist.linux-x86_64/wheel
┃        > Successfully built duckduckgo_search-7.2.1-py3-none-any.whl
┃        > Finished creating a wheel...
┃        > Finished executing pypaBuildPhase
┃        > Running phase: pythonRuntimeDepsCheckHook
┃        > Executing pythonRuntimeDepsCheck
┃        > Checking runtime dependencies for duckduckgo_search-7.2.1-py3-none-any.whl
┃        >   - primp>=0.10.0 not satisfied by version 0.6.5
┃        For full logs, run 'nix log /nix/store/zxvcqqb01ilrwb1k75karm58jz70bbva-python3.12-duckduckgo-search-7.2.1.drv'.
```

### Additional context

_No response_

### System metadata

 nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/pgg4vm83q0kr4hxzcwhdgdiv2yfnh3dw-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250129.9d3ae80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0-dev-pre20250131-083c6de
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/soliprem/.config/nix/nix.conf:/home/soliprem/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/soliprem/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/soliprem/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/soliprem/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/soliprem/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8yscz4n37sq0xdnvag5s0la4nqv2ncjz-lix-2.93.0-dev-pre20250131-083c6de/share`
 - nixpkgs: `/nix/store/pgg4vm83q0kr4hxzcwhdgdiv2yfnh3dw-source`

### Notify maintainers

@drawbu 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380636
