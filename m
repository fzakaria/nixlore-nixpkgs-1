From: "irisjae" <irisjae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Passwordless user sudo broken
Date: Sun, 09 Feb 2025 12:50:02 +0000
Message-ID: <380625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380625
X-GitHub-Login: irisjae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

For passwordless users (i.e. `password = ""`), sudo used to work by tapping Enter. This no longer works. (Actually, using `login` on the shell with empty password doesn't work too.)

An implication is that if one creates a system with a single passwordless suoder, the user can no longer access root.

### Steps to reproduce

I've made [NixOS tests](https://nixos.org/manual/nixos/stable/index.html#sec-nixos-tests) to verify the behavior of NixOS on 22.05 vs the broken behavior on 24.11 (the structure is slightly different due to nixpkgs having changed between the two releases). Run the following tests by `nix-build <test.nix>`.

Works on 22.05
```
let
# release-22.05
nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/380be19fbd2d9079f677978361792cb25e8a3635";
pkgs = import nixpkgs { config = {}; overlays = []; };
unindented- =
	text
	:
		let
		strip_tab_yes_ = lines: builtins .all (line: (line == "") || (pkgs .lib .strings .hasPrefix "\t" line)) lines;
		tabs_stripped_line_ = lines: builtins .map (line: pkgs .lib .strings .removePrefix "\t" line) lines;
		tabs_stripped_ = lines: if (strip_tab_yes_ lines) then (tabs_stripped_ (tabs_stripped_line_ lines)) else lines;
		in

		builtins .concatStringsSep "\n" (tabs_stripped_ (pkgs .lib .strings .splitString "\n" text))
	;
in

import "${nixpkgs}/nixos/tests/make-test-python.nix" 
(
{ pkgs, ... }: 
	{
	name = "test-name";
	nodes = 
		{
		machine1 =
			{
			users =
				{
				mutableUsers = false;
				users =
					{
					user =
						{
						isNormalUser = true;
						extraGroups = [ "wheel" ];
						password = ""; 
						}
						;
					}
					;
				}
				;
			security.sudo.extraConfig = "Defaults lecture = never";
			}
			;
		}
		;
	testScript = { nodes, ... }: 
		unindented-
		''
		machine1.wait_for_unit("default.target")

		machine1.succeed("echo \"\" | su -- user -c \"sudo -S true\" && echo ok")
		''
		;
	}
)
```
Breaks on 24.11
```
let
# release-24.11
nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/3f0a8ac25fb6";
pkgs = import nixpkgs { config = {}; overlays = []; };
inherit (pkgs .testers) runNixOSTest;
unindented- =
	text
	:
		let
		strip_tab_yes_ = lines: builtins .all (line: (line == "") || (pkgs .lib .strings .hasPrefix "\t" line)) lines;
		tabs_stripped_line_ = lines: builtins .map (line: pkgs .lib .strings .removePrefix "\t" line) lines;
		tabs_stripped_ = lines: if (strip_tab_yes_ lines) then (tabs_stripped_ (tabs_stripped_line_ lines)) else lines;
		in

		builtins .concatStringsSep "\n" (tabs_stripped_ (pkgs .lib .strings .splitString "\n" text))
	;
in

runNixOSTest 
{
name = "test-name";
nodes = 
	{
	machine1 = { config, pkgs, ... }: 
		{
		users =
			{
			mutableUsers = false;
			users =
				{
				user =
					{
					isNormalUser = true;
					extraGroups = [ "wheel" ];
					password = ""; 
					}
					;
				}
				;
			}
			;
		security.sudo.extraConfig = "Defaults lecture = never";
		}
		;
	}
	;
testScript = { nodes, ... }: 
	unindented-
	''
	machine1.wait_for_unit("default.target")

	machine1.succeed("echo \"\" | su -- user -c \"sudo -S true\" && echo ok")
	''
	;
}
```
### Expected behaviour

sudo to work for passwordless users

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 ```
- system: `"aarch64-linux"`
 - host os: `Linux 6.6.69, NixOS, 24.11 (Vicuna), 24.11.712512.3f0a8ac25fb6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380625
