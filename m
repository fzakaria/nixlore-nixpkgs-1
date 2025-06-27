From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: implement --transfer-mode flag
Date: Fri, 27 Jun 2025 17:49:36 +0000
Message-ID: <404789.c3013921285@nixpkgs.nixlore.dev>
In-Reply-To: <404789@nixpkgs.nixlore.dev>
References: <404789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404789#issuecomment-3013921285
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ nixos-rebuild-ng switch -v --flake .#target-host --build-host root@build-host --target-host root@target-host --transfer-mode=bastion --debug
> building the system configuration...
> debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'eval', '--raw', 'git+file:///home/ettom/dev/infra/nixos-config#nixosConfigurations."target-host".config.system.build.toplevel.drvPath', '-v'], kwargs={'stdout': -1}, extra_env=None
> debug: nixos_rebuild.process: captured output with stdout='/nix/store/79bhmn9lq9dndsrg8qiydqgz135ccdl4-nixos-system-target-host-25.05.20250612.fd48718.drv', stderr=None
> debug: nixos_rebuild.process: calling run with args=['nix-copy-closure', '-v', '--to', 'root@build-host', PosixPath('/nix/store/79bhmn9lq9dndsrg8qiydqgz135ccdl4-nixos-system-target-host-25.05.20250612.fd48718.drv')], kwargs={}, extra_env={'NIX_SSHOPTS': '-o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.kicc0uaj/ssh-%n -o ControlPersist=60'}
> copying 0 paths...
> debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.kicc0uaj/ssh-%n', '-o', 'ControlPersist=60', 'root@build-host', '--', 'nix', '--extra-experimental-features', "'nix-command flakes'", 'build', "'/nix/store/79bhmn9lq9dndsrg8qiydqgz135ccdl4-nixos-system-target-host-25.05.20250612.fd48718.drv^*'", '--print-out-paths', '-v', '--no-link'], kwargs={'stdout': -1}, extra_env=None
> debug: nixos_rebuild.process: captured output with stdout='/nix/store/g3607lc0fix2ilza1cmqbmq5wm02s1yi-nixos-system-target-host-25.05.20250612.fd48718\n', stderr=None
> debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.kicc0uaj/ssh-%n', '-o', 'ControlPersist=60', 'root@build-host', '--', 'env', 'NIX_SSHOPTS=', 'nix-copy-closure', '-v', '--to', 'root@target-host', '/nix/store/g3607lc0fix2ilza1cmqbmq5wm02s1yi-nixos-system-target-host-25.05.20250612.fd48718'], kwargs={}, extra_env={'NIX_SSHOPTS': ''}
> copying 0 paths...
> debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.kicc0uaj/ssh-%n', '-o', 'ControlPersist=60', 'root@target-host', '--', 'nix-env', '-p', '/nix/var/nix/profiles/system', '--set', '/nix/store/g3607lc0fix2ilza1cmqbmq5wm02s1yi-nixos-system-target-host-25.05.20250612.fd48718'], kwargs={}, extra_env=None
> ssh: Could not resolve hostname target-host: Name or service not known
> Traceback (most recent call last):
>   File "/nix/store/shv1hff9s12y0xgz5x9m7ijg0iaqv7p4-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/__init__.py", line 596, in main
>     execute(sys.argv)
>   File "/nix/store/shv1hff9s12y0xgz5x9m7ijg0iaqv7p4-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/__init__.py", line 509, in execute
>     nix.set_profile(
>   File "/nix/store/shv1hff9s12y0xgz5x9m7ijg0iaqv7p4-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/nix.py", line 633, in set_profile
>     run_wrapper(
>   File "/nix/store/shv1hff9s12y0xgz5x9m7ijg0iaqv7p4-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/process.py", line 137, in run_wrapper
>     r = subprocess.run(
>         ^^^^^^^^^^^^^^^
>   File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/subprocess.py", line 571, in run
>     raise CalledProcessError(retcode, process.args,
> subprocess.CalledProcessError: Command '['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.kicc0uaj/ssh-%n', '-o', 'ControlPersist=60', 'root@target-host', '--', 'nix-env', '-p', '/nix/var/nix/profiles/system', '--set', '/nix/store/g3607lc0fix2ilza1cmqbmq5wm02s1yi-nixos-system-target-host-25.05.20250612.fd48718']' returned non-zero exit status 255.
> debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlPath=/tmp/nixos-rebuild.kicc0uaj/ssh-build-host', '-O', 'exit', 'dummyhost'], kwargs={'capture_output': True}, extra_env=None
> debug: nixos_rebuild.process: captured output with stdout='', stderr='Exit request sent.\n'
> ```
> 
> Note that I can replace the `target-host` hostname with an ip address (reachable from the bastion host) and `ssh` will just time out.

Ok, it seems I missed the set profile part.
