From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos-rebuild-ng: add --add-root in nix.remote_build
Date: Tue, 17 Dec 2024 22:54:02 +0000
Message-ID: <365592.c2549821898@nixpkgs.nixlore.dev>
In-Reply-To: <365592@nixpkgs.nixlore.dev>
References: <365592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365592#issuecomment-2549821898
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada 

Here you go :-) 
```
$ nixos-rebuild-ng switch -f default.nix -A bob --target-host bob --build-host bob --debug
debug: nixos_rebuild.process: calling run with args=['nix-instantiate', '--find-file', 'nixpkgs'], kwargs={'stdout': -1}, extra_env=None
debug: nixos_rebuild.process: captured output stdout='/nix/store/5wvrlpfrwlmg24ywkybvidyzcvki6bwx-source\n', stderr=None
debug: nixos_rebuild.process: calling run with args=['git', '-C', PosixPath('/nix/store/5wvrlpfrwlmg24ywkybvidyzcvki6bwx-source'), 'rev-parse', '--short', 'HEAD'], kwargs={'capture_output': True}, extra_env=None
debug: nixos_rebuild.process: captured output stdout='', stderr='fatal: not a git repository (or any parent up to mount point /)\nStopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).\n'
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix-instantiate', PosixPath('default.nix'), '--attr', 'bob.config.system.build.toplevel', '--add-root', PosixPath('/tmp/nixos-rebuild.ya7377on/98b7b4e36121436686888e9187344654')], kwargs={'stdout': -1}, extra_env=None
debug: nixos_rebuild.process: captured output stdout='/tmp/nixos-rebuild.ya7377on/98b7b4e36121436686888e9187344654\n', stderr=None
debug: nixos_rebuild.process: calling run with args=['nix-copy-closure', '--to', 'bob', PosixPath('/nix/store/1g3pbhalxk7gsg99jsj4kzjg0kpsyv7d-nixos-system-bob-24.11pre-git.drv')], kwargs={}, extra_env={'NIX_SSHOPTS': '-o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.ya7377on/ssh-%n -o ControlPersist=60'}
copying 0 paths...
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.ya7377on/ssh-%n', '-o', 'ControlPersist=60', 'bob', '--', 'mktemp', '-d', '-t', 'nixos-rebuild.XXXXX'], kwargs={'stdout': -1}, extra_env=None
debug: nixos_rebuild.process: captured output stdout='/tmp/nixos-rebuild.IsPkl\n', stderr=None
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.ya7377on/ssh-%n', '-o', 'ControlPersist=60', 'bob', '--', 'nix-store', '--realise', '/nix/store/1g3pbhalxk7gsg99jsj4kzjg0kpsyv7d-nixos-system-bob-24.11pre-git.drv', '--add-root', '/tmp/nixos-rebuild.IsPkl/1bb48eea92c34bb3a33b1d669b2413cc'], kwargs={'stdout': -1}, extra_env=None
debug: nixos_rebuild.process: captured output stdout='/tmp/nixos-rebuild.IsPkl/1bb48eea92c34bb3a33b1d669b2413cc\n', stderr=None
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.ya7377on/ssh-%n', '-o', 'ControlPersist=60', 'bob', '--', 'readlink', '-f', '/tmp/nixos-rebuild.IsPkl/1bb48eea92c34bb3a33b1d669b2413cc'], kwargs={'stdout': -1}, extra_env=None
debug: nixos_rebuild.process: captured output stdout='/nix/store/fsr5bpy8mrxzplr6cpllh9npypv0mm67-nixos-system-bob-24.11pre-git\n', stderr=None
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.ya7377on/ssh-%n', '-o', 'ControlPersist=60', 'bob', '--', 'rm', '-rf', '/tmp/nixos-rebuild.IsPkl'], kwargs={}, extra_env=None
debug: nixos_rebuild.process: calling run with args=['nix', 'copy', '--from', 'ssh://bob', '--to', 'ssh://bob', PosixPath('/nix/store/fsr5bpy8mrxzplr6cpllh9npypv0mm67-nixos-system-bob-24.11pre-git')], kwargs={}, extra_env={'NIX_SSHOPTS': '-o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.ya7377on/ssh-%n -o ControlPersist=60'}
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.ya7377on/ssh-%n', '-o', 'ControlPersist=60', 'bob', '--', 'nix-env', '-p', '/nix/var/nix/profiles/system', '--set', '/nix/store/fsr5bpy8mrxzplr6cpllh9npypv0mm67-nixos-system-bob-24.11pre-git'], kwargs={}, extra_env=None
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.ya7377on/ssh-%n', '-o', 'ControlPersist=60', 'bob', '--', 'env', 'NIXOS_INSTALL_BOOTLOADER=0', '/nix/store/fsr5bpy8mrxzplr6cpllh9npypv0mm67-nixos-system-bob-24.11pre-git/bin/switch-to-configuration', 'switch'], kwargs={}, extra_env={'NIXOS_INSTALL_BOOTLOADER': '0'}
activating the configuration...
setting up /etc...
reloading user units for root...
restarting sysinit-reactivation.target
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlPath=/tmp/nixos-rebuild.ya7377on/ssh-bob', '-O', 'exit', 'dummyhost'], kwargs={'capture_output': True}, extra_env=None
debug: nixos_rebuild.process: captured output stdout='', stderr='Exit request sent.\n'
```

It looked fine to me for both the remote part (mktemp; --add-root on nix-store --realise; and rm -rf) and the local part (--add-root on nix-instantiate).

Are you searching for something else in particular? Let me know if I can help.
