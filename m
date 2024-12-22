From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lua readline sometime print (null)
Date: Sun, 22 Dec 2024 04:57:17 +0000
Message-ID: <367291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367291
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

comes from https://github.com/bakpakin/Fennel/issues/491

## Steps To Reproduce

`shell.nix`:
```nix
{
  pkgs ? import <nixpkgs> { },
}:

with pkgs;
mkShell {
  name = "a.nvim";
  buildInputs = [

    (lua5_1.withPackages (
      p: with p; [
        fennel
        readline
      ]
    ))
  ];
}
```
`~/.config/fennel/fennelrc`:
```fennel
(let [RL (require :readline)]
  (RL.set_options {:histfile "~/.local/share/fennel/history.fnl"})
  (RL.set_readline_name "fennel")
  )
```
```
❯ nix-shell
❯ fennel
Welcome to Fennel 1.5.1 on LuaJIT 2.1.1713773202 Linux/x64!
Use ,help to see available commands.
>> (print 1)
1

>> <C-D>
Compile error: unknown:2:1: Compile error: unknown identifier: null

(null)
* Try looking to see if there's a typo.
* Try using the _G table instead, eg. _G.null if you really want a global.
* Try moving this code to somewhere that null is in scope.
* Try binding null as a local in the scope of this code.
>>
```
## Expected behavior

no error.

## Screenshots

## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

fennel maintainer: @technomancy
fennel packager: @misterio77

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367291
