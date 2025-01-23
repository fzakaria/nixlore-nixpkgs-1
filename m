From: "CrystalSplitter" <CrystalSplitter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: switch --flake fails on Out of Memory Silently
Date: Thu, 23 Jan 2025 04:21:23 +0000
Message-ID: <375725.c2608822440@nixpkgs.nixlore.dev>
In-Reply-To: <375725@nixpkgs.nixlore.dev>
References: <375725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375725#issuecomment-2608822440
X-GitHub-Login: CrystalSplitter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can do!

Same command as last time (but with `nixos-rebuild-ng`)
```bash
[crystal@lamprey:~/dotfiles/nixos]$ nixos-rebuild-ng switch --flake ./
building the system configuration...
evaluating derivation 'path:/home/crystal/dotfiles/nixos#nixosConfigurations.lamprey.config.system.build.toplevel'Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '.#nixosConfigurations.lamprey.config.system.build.toplevel', '--no-link']' died with <Signals.SIGKILL: 9>.
```
With `--verbose`
```bash
[crystal@lamprey:~/dotfiles/nixos]$ nixos-rebuild-ng switch --verbose --flake ./
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '.#nixosConfigurations.lamprey.config.system.build.toplevel', '--no-link', '-v'], kwargs={'stdout': -1}, extra_env=None
evaluating derivation 'path:/home/crystal/dotfiles/nixos#nixosConfigurations.lamprey.config.system.build.toplevel'Traceback (most recent call last):
  File "/nix/store/j7j89bcny0panxiyjhli7w2282fmzvv3-nixos-rebuild-ng-0.0.0/bin/.nixos-rebuild-ng-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/j7j89bcny0panxiyjhli7w2282fmzvv3-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/__init__.py", line 408, in main
    execute(sys.argv)
  File "/nix/store/j7j89bcny0panxiyjhli7w2282fmzvv3-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/__init__.py", line 293, in execute
    path_to_config = nix.build_flake(
                     ^^^^^^^^^^^^^^^^
  File "/nix/store/j7j89bcny0panxiyjhli7w2282fmzvv3-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/nix.py", line 65, in build_flake
    r = run_wrapper(run_args, stdout=PIPE)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/j7j89bcny0panxiyjhli7w2282fmzvv3-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/process.py", line 130, in run_wrapper
    r = subprocess.run(
        ^^^^^^^^^^^^^^^
  File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/subprocess.py", line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '.#nixosConfigurations.lamprey.config.system.build.toplevel', '--no-link', '-v']' died with <Signals.SIGKILL: 9>.
```
Indeed, this is quite a bit clearer. Even just saying there's an error is an improvement.
