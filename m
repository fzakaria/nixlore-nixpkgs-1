From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/virtualisation: changing virtualisation.libvirt.hooks.qemu and switching generation doesn't update symlinks
Date: Tue, 28 Jan 2025 18:48:32 +0000
Message-ID: <377609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377609
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

As title says. Talked about it with someone else on the NixOS matrix room, and they were also able to reproduce it.
I define it this way, and whenever I make any change, the symlink at `/var/lib/libvirt/hooks/qemu.d/start-network` doesn't get updated. It does on reboot.  

```
virtualisation.libvirt.hooks.qemu = {
					start-network = pkgs.writers.writeFish "start-network" ''
						set command ${pkgs.libvirt}/bin/virsh
						set default_info ($command net-info default)
						set active (echo $default_info[3] | grep -o yes)
						
						if test $active != yes
							$command net-start default
						end
					'';
				};
			};
```

### Steps to reproduce

1. Define the hook as shown previously
2. Make any change
3. `cat /var/lib/libvirt/hooks/qemu.d/start-network`
4. Observe how there's no change.

### Expected behaviour

The symlink to the file is updated, pointing to the new/modified script hook file.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Also, according to https://libvirt.org/hooks.html#etc-libvirt-hooks-qemu , why aren't the files put under /etc?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10-zen1, NixOS, 25.05 (Warbler), 25.05.20250126.852ff1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/wshnc0kqk1qz7iffb1yqri8a5cy6v7w5-source`


### Notify maintainers

@YBeaugnon is the one that added the hooks code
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
GitHub: https://github.com/NixOS/nixpkgs/issues/377609
