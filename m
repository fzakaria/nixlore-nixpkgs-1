From: "DUOLabs333" <DUOLabs333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using `curl` to retrieve a HTTPS url that requires a self-signed certificate fails on macOS
Date: Wed, 28 Aug 2024 17:16:26 +0000
Message-ID: <337982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337982
X-GitHub-Login: DUOLabs333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Let's say you have a website at `https://testing.local`, and you need to set your DNS server to `w.x.y.z` in the Preferences Pane to access it. `curl https://testing.local` will fail with `curl: (35) OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix-shell` with
```nix
# shell.nix
let
  pkgs = import  <nixpkgs> {};
in
  pkgs.mkShell {
    packages = [ pkgs.git pkgs.curl ];
    # ...
  }
  ```
2. Run a server on `a.b.c.d` (it doesn't matter what it is)
3. Set up a DNS server such that `foo.bar` resolves to `a.b.c.d`
4. Add this DNS server to your DNS settings in the Preferences Pane
5. Run `curl https://testing.local`
6. See error

### Expected behavior
There should be no error when running the command.

### Screenshots
N/A

### Additional context
Interestingly, `curl https://a.b.c.d` works as expected.

This seems to be a certificate issue: bypassing SSL certificate verification with `-k` fixes the issue. I am using a custom SSL certificate, but I'm not sure how to point NIX to it.

After some digging, I found that this has been brought up before: https://github.com/NixOS/nixpkgs/issues/283793

### Notify maintainers

@lovek323

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.4.0, macOS 11.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/Users/system/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337982
