From: "UnderTheCarpet" <UnderTheCarpet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: `--include` flags are errorneously passed to `nix-store`
Date: Wed, 12 Feb 2025 13:53:53 +0000
Message-ID: <381457.c2653779407@nixpkgs.nixlore.dev>
In-Reply-To: <381457@nixpkgs.nixlore.dev>
References: <381457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381457#issuecomment-2653779407
X-GitHub-Login: UnderTheCarpet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
debug: nixos_rebuild.process: calling run with args=['nix-instantiate', '--find-file', 'nixpkgs', '--include', 'nixos-config=configuration.nix', '--include', 'nixpkgs=/home/myuser/.nix-defexpr/channels/pinned_nixpkgs'], kwargs={'stdout': -1}, extra_env=None
debug: nixos_rebuild.process: captured output stdout='/home/myuser/.nix-defexpr/channels/pinned_nixpkgs\n', stderr=None
debug: nixos_rebuild.process: calling run with args=['git', '-C', PosixPath('/home/myuser/.nix-defexpr/channels/pinned_nixpkgs'), 'rev-parse', '--short', 'HEAD'], kwargs={'capture_output': True}, extra_env=None
debug: nixos_rebuild.process: captured output stdout='', stderr='fatal: not a git repository (or any parent up to mount point /)\nStopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).\n'
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix-instantiate', '<nixpkgs/nixos>', '--attr', 'config.system.build.toplevel', '--add-root', PosixPath('/tmp/nixos-rebuild.xw__bre_/5b92f46c792841249a13aed20d9489d5')], kwargs={'stdout': -1}, extra_env=None
debug: nixos_rebuild.process: captured output stdout='/tmp/nixos-rebuild.xw__bre_/5b92f46c792841249a13aed20d9489d5\n', stderr=None
debug: nixos_rebuild.process: calling run with args=['nix-copy-closure', '--to', 'remotehost', PosixPath('/nix/store/88k50ywlbn2f31zmqkm65bh3g3bawdjd-nixos-system-myhostname-25.05pre-git.drv')], kwargs={}, extra_env={'NIX_SSHOPTS': '-o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.xw__bre_/ssh-%n -o ControlPersist=60'}
copying 0 paths...
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.xw__bre_/ssh-%n', '-o', 'ControlPersist=60', 'remotehost', '--', 'mktemp', '-d', '-t', 'nixos-rebuild.XXXXX'], kwargs={'stdout': -1}, extra_env=None
debug: nixos_rebuild.process: captured output stdout='/tmp/nixos-rebuild.MecXs\n', stderr=None
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.xw__bre_/ssh-%n', '-o', 'ControlPersist=60', 'remotehost', '--', 'nix-store', '--realise', '/nix/store/88k50ywlbn2f31zmqkm65bh3g3bawdjd-nixos-system-myhostname-25.05pre-git.drv', '--add-root', '/tmp/nixos-rebuild.MecXs/b31bb5a713db4b68bc137670fc3c15e2', '--include', 'nixos-config=configuration.nix', '--include', 'nixpkgs=/home/myuser/.nix-defexpr/channels/pinned_nixpkgs', '--no-out-link'], kwargs={'stdout': -1}, extra_env=None
error: unknown flag '--include'
Try 'nix-store --help' for more information.
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.xw__bre_/ssh-%n', '-o', 'ControlPersist=60', 'remotehost', '--', 'rm', '-rf', '/tmp/nixos-rebuild.MecXs'], kwargs={}, extra_env=None
Traceback (most recent call last):
  File "/nix/store/gwxrdmkr2wkqj0g8cqjrjsfgsymsiznm-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/__init__.py", line 561, in main
    execute(sys.argv)
  File "/nix/store/gwxrdmkr2wkqj0g8cqjrjsfgsymsiznm-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/__init__.py", line 457, in execute
    path_to_config = nix.build_remote(
                     ^^^^^^^^^^^^^^^^^
  File "/nix/store/gwxrdmkr2wkqj0g8cqjrjsfgsymsiznm-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/nix.py", line 108, in build_remote
    r = run_wrapper(
        ^^^^^^^^^^^^
  File "/nix/store/gwxrdmkr2wkqj0g8cqjrjsfgsymsiznm-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/process.py", line 132, in run_wrapper
    r = subprocess.run(
        ^^^^^^^^^^^^^^^
  File "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/lib/python3.12/subprocess.py", line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.xw__bre_/ssh-%n', '-o', 'ControlPersist=60', 'remotehost', '--', 'nix-store', '--realise', '/nix/store/88k50ywlbn2f31zmqkm65bh3g3bawdjd-nixos-system-myhostname-25.05pre-git.drv', '--add-root', '/tmp/nixos-rebuild.MecXs/b31bb5a713db4b68bc137670fc3c15e2', '--include', 'nixos-config=configuration.nix', '--include', 'nixpkgs=/home/myuser/.nix-defexpr/channels/pinned_nixpkgs', '--no-out-link']' returned non-zero exit status 1.
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlPath=/tmp/nixos-rebuild.xw__bre_/ssh-remotehost', '-O', 'exit', 'dummyhost'], kwargs={'capture_output': True}, extra_env=None
debug: nixos_rebuild.process: captured output stdout='', stderr='Exit request sent.\n'
```
