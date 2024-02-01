From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: WezTerm lost bunderIdentifier in macOS `InputMethodKit`
Date: Thu, 01 Feb 2024 06:57:06 +0000
Message-ID: <285466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285466
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Input methods cannot work properly in the Nix packaged version of WezTerm due to missing application IdentifierId.

### Steps To Reproduce

A simple input method code example

[macOS input method kit doc](https://developer.apple.com/documentation/objectivec/nsobject/1385363-handle)
```swift
    override func inputText(_ string: String!, client sender: Any!) -> Bool {
        NSLog(string)
        // get client to insert
        guard let client = sender as? IMKTextInput else {
            return false
        }

        let iden = client.bundleIdentifier() ?? "none"
        NSLog(iden) // missing bundleIdentifier

        client.insertText(string, replacementRange: NSRange(location: NSNotFound, length: NSNotFound))
        return true
    }
```
### Additional context

Chinese users need to use a software called input method that intercepts keyboard input and shows candidate words for Chinese characters. When I'm editing in Vim, I want the input method to be enabled in insert mode and disabled when pressing esc to go back to normal mode. My input method determines which applications to enable this feature in through the application IdentifierId provided in the handle method of the macOS input method protocol.

This behavior works correctly when downloading WezTerm from its github repo, but not in the Nix packaged version.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2.1`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285466
