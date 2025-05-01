From: "ettom" <ettom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: cancelling a rebuild with --target-host and --build-host
Date: Thu, 01 May 2025 11:57:16 +0000
Message-ID: <403269.c2844706951@nixpkgs.nixlore.dev>
In-Reply-To: <403269@nixpkgs.nixlore.dev>
References: <403269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403269#issuecomment-2844706951
X-GitHub-Login: ettom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `NIX_SSHOPTS=-tt` breaks the build for me:
```
$ NIX_SSHOPTS="-tt" nixos-rebuild-ng switch -v --flake .#target --build-host root@builder --target-host root@target
warning: detected option '-tt' in NIX_SSHOPTS. SSH's TTY may cause issues, it is recommended to remove this option
warning: if you want to prompt for sudo password use '--ask-sudo-password' option instead
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'eval', '--raw', 'git+file:///home/ettom/nixos-config#nixosConfigurations.target.config.system.build.toplevel.drvPath', '-v'], kwargs={'stdout': -1}, extra_env=None
warning: Git tree '/home/ettom/nixos-config' is dirty
debug: nixos_rebuild.process: captured output stdout='/nix/store/wkli9l0kvvc47lznwsxq7dz95yilrxyk-nixos-system-target-24.11.20250428.330d0a4.drv', stderr=None
debug: nixos_rebuild.process: calling run with args=['nix-copy-closure', '-v', '--to', 'root@builder', PosixPath('/nix/store/wkli9l0kvvc47lznwsxq7dz95yilrxyk-nixos-system-target-24.11.20250428.330d0a4.drv')], kwargs={}, extra_env={'NIX_SSHOPTS': '-o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.y3r1veva/ssh-%n -o ControlPersist=60 -tt'}
copying 0 paths...
debug: nixos_rebuild.process: calling run with args=['ssh', '-tt', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.y3r1veva/ssh-%n', '-o', 'ControlPersist=60', 'root@builder', '--', 'nix', '--extra-experimental-features', "'nix-command flakes'", 'build', "'/nix/store/wkli9l0kvvc47lznwsxq7dz95yilrxyk-nixos-system-target-24.11.20250428.330d0a4.drv^*'", '--print-out-paths', '-v', '--no-link'], kwargs={'stdout': -1}, extra_env=None
Shared connection to tsau.ee closed.
debug: nixos_rebuild.process: captured output stdout='\n\x1b[0m\x1b[K\n[\x1b[32;1m0\x1b[0m/1 built] \x1b[0m\x1b[K\n\x1b[K/nix/store/jmd6dw015bjy5cbdcgsqxyjych3917hf-nixos-system-target-24.11.20250428.330d0a4\n', stderr=None
debug: nixos_rebuild.process: calling run with args=['nix', 'copy', '-v', '--from', 'ssh://root@builder', '--to', 'ssh://root@target', PosixPath('\x1b[0m\x1b[K\n[\x1b[32;1m0\x1b[0m/1 built] \x1b[0m\x1b[K\n\x1b[K/nix/store/jmd6dw015bjy5cbdcgsqxyjych3917hf-nixos-system-target-24.11.20250428.330d0a4')], kwargs={}, extra_env={'NIX_SSHOPTS': '-o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.y3r1veva/ssh-%n -o ControlPersist=60 -tt'}
error: getting status of '/home/ettom/nixos-config/
       [0/1 built] 
       /nix/store/jmd6dw015bjy5cbdcgsqxyjych3917hf-nixos-system-target-24.11.20250428.330d0a4': No such file or directory
Traceback (most recent call last):
  File "/nix/store/bm22dbip8fjl0hql9l5d11cw001m35gl-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/__init__.py", line 574, in main
    execute(sys.argv)
  File "/nix/store/bm22dbip8fjl0hql9l5d11cw001m35gl-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/__init__.py", line 482, in execute
    nix.copy_closure(
  File "/nix/store/bm22dbip8fjl0hql9l5d11cw001m35gl-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/nix.py", line 235, in copy_closure
    nix_copy(to_host, from_host)
  File "/nix/store/bm22dbip8fjl0hql9l5d11cw001m35gl-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/nix.py", line 210, in nix_copy
    run_wrapper(
  File "/nix/store/bm22dbip8fjl0hql9l5d11cw001m35gl-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/process.py", line 132, in run_wrapper
    r = subprocess.run(
        ^^^^^^^^^^^^^^^
  File "/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/lib/python3.12/subprocess.py", line 573, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['nix', 'copy', '-v', '--from', 'ssh://root@builder', '--to', 'ssh://root@target', PosixPath('\x1b[0m\x1b[K\n[\x1b[32;1m0\x1b[0m/1 built] \x1b[0m\x1b[K\n\x1b[K/nix/store/jmd6dw015bjy5cbdcgsqxyjych3917hf-nixos-system-target-24.11.20250428.330d0a4')]' returned non-zero exit status 1.
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlPath=/tmp/nixos-rebuild.y3r1veva/ssh-builder', '-O', 'exit', 'dummyhost'], kwargs={'capture_output': True}, extra_env=None
debug: nixos_rebuild.process: captured output stdout='', stderr='Exit request sent.\n'

```
