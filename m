From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: snscrape ('FileFinder' object has no attribute 'find_module')
Date: Sat, 13 Jul 2024 21:50:40 +0000
Message-ID: <326940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326940
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
snscrape installation returns the following error:
```
...
sourcing setup hook '/nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh'
sourcing setup hook '/nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0/nix-support/setup-hook'
sourcing setup hook '/nix/store/9rz99vibv1782dxjkwvxr29s7f2f86wl-binutils-wrapper-2.42/nix-support/setup-hook'
Traceback (most recent call last):
  File "/nix/store/j8qyygh6vdzb1wydf4ry5nnnf1mhfg4x-python3.12-snscrape-0.7.0.20230622/bin/.snscrape-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/j8qyygh6vdzb1wydf4ry5nnnf1mhfg4x-python3.12-snscrape-0.7.0.20230622/lib/python3.12/site-packages/snscrape/_cli.py", line 308, in main
    args = parse_args()
           ^^^^^^^^^^^^
  File "/nix/store/j8qyygh6vdzb1wydf4ry5nnnf1mhfg4x-python3.12-snscrape-0.7.0.20230622/lib/python3.12/site-packages/snscrape/_cli.py", line 233, in parse_args
    import snscrape.modules
  File "/nix/store/j8qyygh6vdzb1wydf4ry5nnnf1mhfg4x-python3.12-snscrape-0.7.0.20230622/lib/python3.12/site-packages/snscrape/modules/__init__.py", line 17, in <module>
    _import_modules()
  File "/nix/store/j8qyygh6vdzb1wydf4ry5nnnf1mhfg4x-python3.12-snscrape-0.7.0.20230622/lib/python3.12/site-packages/snscrape/modules/__init__.py", line 13, in _import_modules
    module = importer.find_module(moduleName).load_module(moduleName)
             ^^^^^^^^^^^^^^^^^^^^
AttributeError: 'FileFinder' object has no attribute 'find_module'
sourcing setup hook '/nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9/nix-support/setup-hook'
sourcing setup hook '/nix/store/immpqad79q7wnarhlqcp0p4l9c5sc3wf-set-java-classpath-hook/nix-support/setup-hook'
error: builder for '/nix/store/z4fj6p0gsc1iavzpws23ibbj2lmj3c58-python3.12-snscrape-0.7.0.20230622.drv' failed with exit code 1
```
### Notify maintainers

@ivan
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, Athena OS, 24.11 (Vicuna), 24.11pre652179.7e7c39ea35c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager, nixos, nixpkgs"`
 - nixpkgs: `/home/athena/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326940
