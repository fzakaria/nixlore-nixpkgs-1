From: "nanozuki" <nanozuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `gopls` can not work in project with go mod `go 1.22`
Date: Mon, 04 Mar 2024 05:52:46 +0000
Message-ID: <293180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293180
X-GitHub-Login: nanozuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Gopls not work with `go_1_22` in a `go 1.22` go project.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `go_1_22` and `gopls` in home-manager
2. Create a go hello world project: `mkdir hello && cd hello && go mod init "hello"`
   ```go
   package main

   import "fmt"

   func main() {
	fmt.Println("Hello, World!")
   }
   ```
3. Use editor neovim open this file, navigate to function `Println`, call `GoToDefination`. Nothing happened.
5. If I modified the `go.mod` file, change go version to `go 1.21`, the editor can navigate to the definition.

### Expected behavior

At step 3, the editor can go to built-in definition for `fmt.Println`.

### Additional context

If needed, I can create a repo use flake.nix to reproduce these situation, or any other things to help to solve this.

Some other report: https://github.com/NixOS/nixpkgs/pull/290212#discussion_r1510616953

### Notify maintainers

@zowoq @kirillrdy 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.3.0, macOS 14.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/fpr5fsl88azrdsbzjpfq2hk307bbr7cm-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293180
