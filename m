From: "mrmagic223325" <mrmagic223325@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to compile Ada code with Alire and GPRbuild
Date: Sat, 13 Apr 2024 19:18:58 +0000
Message-ID: <303886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303886
X-GitHub-Login: mrmagic223325
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I installed `alire`, `gnat`, and `gprbuild` through home-manager and created a new Alire crate with `alr init --bin hello`. I then tried building the crate with `alr build` which threw the error in the first attached screenshot. I did some experimenting to try to solve the issue myself but eventually got stuck on the second error message.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `alire`, `gnat`, and `gprbuild` through home-manager
2. Create a new crate with `alr init --bin newcrate`
3. Compile the crate with `alr build`

### Expected behavior
The code should compile just fine.

### Screenshots
Default behavior: ![image](https://github.com/NixOS/nixpkgs/assets/76184901/c78e1259-d08e-4af6-9abd-e4aea3da6b19)
After selecting everything under `gprconfig`: 
![image](https://github.com/NixOS/nixpkgs/assets/76184901/a7f78720-6883-44c1-ad05-7bc3f511036b)
Using `nix-shell`: 
![image](https://github.com/NixOS/nixpkgs/assets/76184901/d085dedf-d5df-4b90-a93f-5afa5dfc4464)




### Additional context
Using `nix-shell -p alire gnat gprbuild` yields a working environment for compiling Ada code with Alire and crates created inside the nix-shell will compile fine while crates created outside of it return the same error.

### Notify maintainers

@sternenseemann

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.2, NixOS, 24.05 (Uakari), 24.05.20240329.d8fe5e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.0`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303886
