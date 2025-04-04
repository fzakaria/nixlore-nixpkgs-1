From: "KongJian520" <KongJian520@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: volatility3: OSError:Read-only file system
Date: Fri, 04 Apr 2025 09:46:36 +0000
Message-ID: <395974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395974
X-GitHub-Login: KongJian520
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When I use it to analyze images, I can't do it anywhere like other distributions. I wonder if there is any way to circumvent this issue?

### Steps to reproduce

add : `environment.systemPackages = with pkgs; [volatility3];`

> $ vol -f WIN-IRBP5Q8F25I-20250306-172341.raw windows.pstree


```
Volatility 3 Framework 2.11.0
WARNING  volatility3.framework.plugins: Automagic exception occurred: OSError: [Errno 30] Read-only file system: '/nix/store/jwimp466l5amkbf7js7y52jjvzxfgkq1-volatility3-2.11.0/lib/python3.12/site-packages/volatility3/symbols/windows'

Unsatisfied requirement plugins.PsTree.kernel.symbol_table_name: 

A symbol table requirement was not fulfilled.  Please verify that:
	The associated translation layer requirement was fulfilled
	You have the correct symbol file for the requirement
	The symbol file is under the correct directory or zip file
	The symbol file is named appropriately or contains the correct banner

Unable to validate the plugin requirements: ['plugins.PsTree.kernel.symbol_table_name']
```


### Expected behaviour

It should run as normal as it does on other systems instead of echoing OSERROR

### Screenshots

_No response_

### Relevant log output

```console
Volatility 3 Framework 2.11.0
WARNING  volatility3.framework.plugins: Automagic exception occurred: OSError: [Errno 30] Read-only file system: '/nix/store/jwimp466l5amkbf7js7y52jjvzxfgkq1-volatility3-2.11.0/lib/python3.12/site-packages/volatility3/symbols/windows'

Unsatisfied requirement plugins.PsTree.kernel.symbol_table_name: 

A symbol table requirement was not fulfilled.  Please verify that:
	The associated translation layer requirement was fulfilled
	You have the correct symbol file for the requirement
	The symbol file is under the correct directory or zip file
	The symbol file is named appropriately or contains the correct banner

Unable to validate the plugin requirements: ['plugins.PsTree.kernel.symbol_table_name']
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.21, NixOS, 25.05 (Warbler), 25.05.20250402.2c8d3f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/home/kongjian/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@fabaff

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395974
