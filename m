From: "SpiderUnderUrBed" <SpiderUnderUrBed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: custom vscode extension override does not work
Date: Tue, 24 Sep 2024 06:37:22 +0000
Message-ID: <344141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344141
X-GitHub-Login: SpiderUnderUrBed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

`pkgs.vscode-utils.buildVscodeMarketplaceExtension rec {` does not work. (or does not work with a file uri), as in, whatever you install wont appear on the list of installed extentions

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download a extension from the vscode store, (i am working on my own extension but the issue should be there regardless)
2. Add something along the lines of this to your configuration.nix or flake:
```
package = pkgs.vscode-utils.buildVscodeMarketplaceExtension rec {
    mktplcRef = {
      name = "package name";
      version = "verion";
      publisher = "private";
    };
    vsix = builtins.fetchurl {
      #url = "/home/your-user-dir/private";
      url = "file:///home/your-user-dir/private";
      sha256 = "SHA-GOES-HERE";
      #unpack = false; 
   };
    dontUnpack = true;
}
```
3. add it to vscode extentions overrides:
```
(vscode-with-extensions.override {
vscodeExtensions = with vscode-extensions; [
package
...  
```
the extention likely wont work

### Expected behavior
A clear and concise description of what you expected to happen.
The extension is supposed to appear in vscode installed extensions

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344141
