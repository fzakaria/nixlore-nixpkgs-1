From: "perryrip" <perryrip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: @r-ryantm can't update oh-my-posh
Date: Thu, 02 Jan 2025 01:34:56 +0000
Message-ID: <370088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370088
X-GitHub-Login: perryrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

According to the [bot's logs](https://nixpkgs-update-logs.nix-community.org/oh-my-posh/2024-12-28.log) the update fails because of [this test](https://github.com/JanDeDobbeleer/oh-my-posh/blob/61df82ddb245afd23b5c16b16a5e05010ab8196f/src/segments/upgrade_test.go).

## Expected behavior

The bot should be able to upgrade the package without any test failing.

## Additional context
Log:
```
oh-my-posh 24.11.4 -> 24.17.1 https://github.com/jandedobbeleer/oh-my-posh/releases
attrpath: oh-my-posh
Checking auto update branch...
No auto update branch exists
[version] 
[version] generic version rewriter does not support multiple hashes
[rustCrateVersion] 
[rustCrateVersion] No cargoSha256 or cargoHash found
[golangModuleVersion] 
[golangModuleVersion] Found old vendorHash = "sha256-bOjIwBPxu/BfRaAcZTXf4xCGvVXnumb2++JZTx7ZG1s="
[golangModuleVersion] Replaced vendorHash with sha256-zA0arhpIxz8nnmUBXrAXAucWzUYO6dhYwsH4I5SyHMw=
Received ExitFailure 1 when running
Raw command: nix-build --option sandbox true --arg config "{ allowBroken = true; allowUnfree = true; allowAliases = false; }" --arg overlays "[ ]" -A oh-my-posh
nix build failed.
Building subPackage ./runtime
Building subPackage ./runtime/battery
Building subPackage ./runtime/cmd
Building subPackage ./runtime/http
Building subPackage ./runtime/mock
Building subPackage ./runtime/path
Building subPackage ./segments
Building subPackage ./shell
Building subPackage ./template
Building subPackage ./terminal
Building subPackage ./upgrade
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	github.com/jandedobbeleer/oh-my-posh/src	0.005s [no tests to run]
ok  	github.com/jandedobbeleer/oh-my-posh/src/cache	0.002s
ok  	github.com/jandedobbeleer/oh-my-posh/src/color	0.005s
ok  	github.com/jandedobbeleer/oh-my-posh/src/config	0.007s
ok  	github.com/jandedobbeleer/oh-my-posh/src/prompt	0.011s
ok  	github.com/jandedobbeleer/oh-my-posh/src/properties	0.003s
ok  	github.com/jandedobbeleer/oh-my-posh/src/runtime	0.003s
ok  	github.com/jandedobbeleer/oh-my-posh/src/runtime/battery	0.002s
ok  	github.com/jandedobbeleer/oh-my-posh/src/runtime/http	0.004s
--- FAIL: TestUpgrade (0.00s)
    assertions.go:193: 
                        
	Error Trace:	upgrade_test.go:84
        
	Error:		Not equal: [41mtru[0m[42mfals[0me
        
	Messages:	Should upgrade
        
FAIL
FAIL	github.com/jandedobbeleer/oh-my-posh/src/segments	0.239s
FAIL
 
```
## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`
 ```
## Notify maintainers

@lucperkins, @urandom2

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370088
