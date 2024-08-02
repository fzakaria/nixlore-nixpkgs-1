From: "GsakuL" <GsakuL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions: allow dependencies on other VSCode extensions
Date: Fri, 02 Aug 2024 10:53:47 +0000
Message-ID: <331738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331738
X-GitHub-Login: GsakuL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
VS Code Extensions can have dependencies, due to sharing code; or because they are an "extension pack", which bundles other extensions.

In most cases, when I install an extension with "real" dependencies (not just  n extension pack), I "don't care" what it needs; but I want it to "just work". Essentially like all other "normal" (non vs code) packages

### Steps To Reproduce
1. install `pkgs.vscode-extensions.ms-vscode.cpptools-extension-pack` into VS Code via HomeManager:
```nix
{
  programs.vscode = {
      enable = true;
      mutableExtensionsDir = false;
      extensions = [ pkgs.vscode-extensions.ms-vscode.cpptools-extension-pack ];
  }
}
```
2. rebuild
3. start VS Code (may reload windows due to extension change)
4. look at Extension-Tab `@installed c++` 
5. see that e.g. "C/C++ Themes" (`cpptools-themes`) is missing (I have `cpptools` and `cmake-tools` installed manually)

### Expected behavior
the following `pkgs.vscode-extensions` extensions should be installed alongside (automatically):
- `ms-vscode.cpptools`
- `ms-vscode.cmake-tools`
- `ms-vscode.cpptools-themes`

### Screenshots

![image](https://github.com/user-attachments/assets/7d9bc38d-4d09-4d44-8495-b4b35b82b38a)


### Additional context
I could not find information if a proposal like this was already rejected. This is also not a "breaking bug", I just didn't think the other issue categories fit any better It's more of a improvement/feature request.

Currently I have to list every dependency manually, and if one gets added in the future I need to check and adjust again. Also if ones get removed as deps, they would accumulate since I wouldn't notice.

VSCode behaved strangely when having a "mixed" extensions directory, thus I made it non-mutable.

Also I wanted to (amongst others) add/contribute `marus25.cortex-debug` however, it has 4 dependencies.
![image](https://github.com/user-attachments/assets/c24ae63d-12c7-4beb-b0fe-ac8df5cdfa1f)
It be nice to also have it "documented in code", that these depend on each other and should also be updated together (also if one extension is used by many other different extensions, that have different people as maintainers)

Dependencies may be read from the `package.json` under `extensionDependencies` if there could be a build-check. (but would have to be opt-in, as to no break current extensions)

![image](https://github.com/user-attachments/assets/7d7e2513-4c3e-4d95-8d06-a29414085c3a)
also there is a difference between "dependencies" and "extension pack" also shown in the marketplace.
(`extensionPack` in the `package.json`) however I feel like in both case, the referenced extensions there are intended to be also installed

### Notify maintainers

@superherointj since they created the [document on how to add new extensions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/extensions/README.md)
@eadwu @synthetica @bobby285271 @Enzime since they are noted as maintainers for ` vscode` 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.11 (Vicuna), 24.11.20240703.9f4128e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/dk2rpyb6ndvfbf19bkb2plcz5y3k8i5v-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331738
