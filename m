From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos-rebuild-ng: improve documentation
Date: Sun, 08 Dec 2024 11:51:52 +0000
Message-ID: <361750.c2525679989@nixpkgs.nixlore.dev>
In-Reply-To: <361750@nixpkgs.nixlore.dev>
References: <361750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361750#issuecomment-2525679989
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jlamur I put a fix for `--target-host` in Nix classic in [af4fad1](https://github.com/NixOS/nixpkgs/commit/af4fad1f21ee3f7d9d5ed61d1f2393a1d37b134c), but since all my systems use Flake it is difficult to test.
> 
> Can you test?

Thanks for your quick reaction time!

The remote_build phase seems to be working well now. However, I think there is still a bug when the `--target-host` and `--build-host` are the same: it seems that nixos-rebuild-ng tries to copy the output from and to the host, ie. it does something like:
```
ssh bob -- nix-copy-closure --to bob /nix/store/mysystem
```
which is not what I expected and will fail since my host `bob` does not know how to ssh to itself.

Is it the correct behavior? I am not sure that it was supposed to work on the legacy nixos-rebuild though.

Full trace:
```
$ nixos-rebuild-ng -f default.nix -A bob switch --target-host bob --build-host bob -v
[...]
debug: nixos_rebuild.process: captured output stdout='/nix/store/1g3pbhalxk7gsg99jsj4kzjg0kpsyv7d-nixos-system-bob-24.11pre-git.drv\n', stderr=None
debug: nixos_rebuild.process: calling run with args=['nix-copy-closure', '-v', '--to', 'bob', PosixPath('/nix/store/1g3pbhalxk7gsg99jsj4kzjg0kpsyv7d-nixos-system-bob-24.11pre-git.drv')], kwargs={}, extra_env={'NIX_SSHOPTS': '-o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.0ie6i9_c/ssh-%n -o ControlPersist=60'}
copying 0 paths...
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.0ie6i9_c/ssh-%n', '-o', 'ControlPersist=60', 'bob', '--', 'nix-store', '--realise', '/nix/store/1g3pbhalxk7gsg99jsj4kzjg0kpsyv7d-nixos-system-bob-24.11pre-git.drv', '-v'], kwargs={'stdout': -1}, extra_env=None
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
debug: nixos_rebuild.process: captured output stdout='/nix/store/fsr5bpy8mrxzplr6cpllh9npypv0mm67-nixos-system-bob-24.11pre-git\n', stderr=None
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.0ie6i9_c/ssh-%n', '-o', 'ControlPersist=60', 'bob', '--', 'env', 'NIX_SSHOPTS=', 'nix-copy-closure', '-v', '--to', 'bob', '/nix/store/fsr5bpy8mrxzplr6cpllh9npypv0mm67-nixos-system-bob-24.11pre-git'], kwargs={}, extra_env={'NIX_SSHOPTS': ''}
Host key verification failed.
SSH stdout first line:
error: failed to start SSH connection to 'bob'
[...]
```
